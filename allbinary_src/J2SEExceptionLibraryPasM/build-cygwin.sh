#!/usr/bin/env bash

# Compiles the generated Object Pascal units with Free Pascal.
# The generated unit names are the Java class names without the package while the files are in Java package directories.
# Every directory with a unit is added to the fpc unit path so the uses clauses find units in other packages.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
fpc="$(cygpath -u "$3")"
read -r -a compiler_flags <<< "$4"
fail_on_error="$5"
shift 5

if [ ! -x "$fpc" ]; then
    echo "Free Pascal compiler not found: $fpc. Set fpc.executable in the pom or with -Dfpc.executable=" >&2
    exit 1
fi

rm -rf "$output_dir"
mkdir -p "$output_dir"

unit_paths=()
add_unit_paths() {
    local unit_dir
    while IFS= read -r -d '' unit_dir; do
        unit_paths+=("-Fu$(cygpath -m "$unit_dir")")
    done < <(find "$1" -type f -name '*.pas' -printf '%h\0' | sort -zu)
}

add_unit_paths "$source_dir"
# Hand written Java runtime units (JavaLang, JavaUtil, JavaIo, JavaNio...) the generated units use, like
# J2SEForCSharpLibraryCSharpM for C# and J2SEForPythonLibraryPyM for Python. Override with OBJECT_PASCAL_RUNTIME_SOURCE.
runtime_dir="$(cygpath -u "${OBJECT_PASCAL_RUNTIME_SOURCE:-G:/mnt/bc/mydev/workopascal/j2me/J2SEForObjectPascalLibraryPasM/src/main/java}")"
if [ -d "$runtime_dir" ]; then
    if [ "$runtime_dir" != "$source_dir" ]; then
        add_unit_paths "$runtime_dir"
    fi
else
    echo "Warning: Object Pascal Java runtime source directory does not exist: $runtime_dir" >&2
fi
# Dependency units such as jsinterop annotations are compiled when a generated unit uses them
for dependency_dir in "$@"; do
    dependency_dir="$(cygpath -u "$dependency_dir")"
    if [ -d "$dependency_dir" ]; then
        add_unit_paths "$dependency_dir"
    else
        echo "Warning: Object Pascal dependency source directory does not exist: $dependency_dir" >&2
    fi
done

# One -Fu per package directory of every dependency is longer than the Windows command line allows
# (Argument list too long), so the unit paths go in an fpc options file passed with @file.
# fpc searches the -Fu paths of an options file last first (the command line is first first), so the file is written
# in reverse to keep the nearest first order of the pom (own sources, runtime, then the dependency source paths).
unit_paths_file="$output_dir/unit-paths.cfg"
: > "$unit_paths_file"
for (( index = ${#unit_paths[@]} - 1; index >= 0; index-- )); do
    printf '%s\n' "${unit_paths[$index]}" >> "$unit_paths_file"
done

compiled=0
failures=()
unit_log="$output_dir/unit-compile.log"

# Object Pascal memory pass 2026-12-21: fpc 3.2.4 can crash ("Compilation raised exception internally", EListError List
# index exceeds bounds (0)) when a unit of a ring of units that use each other in their implementation is recompiled
# because another unit of the ring changed in an earlier session of this unit-by-unit pass: it force-reloads the ring
# (microemu-javase-swt: SwtFontManager, SwtDisplayGraphics, SwtDisplayComponent, SwtDeviceDisplay, SwtDeviceComponent).
# The same unit compiles with -B, which compiles every unit it uses in that ONE session, so the unit is retried once with -B.
compile_unit() {
    "$fpc" "$@" "${compiler_flags[@]}" "-FU$(cygpath -m "$output_dir")" "@$(cygpath -m "$unit_paths_file")" "$(cygpath -m "$source")" > "$unit_log" 2>&1
    local status=$?
    cat "$unit_log"
    return $status
}
while IFS= read -r -d '' source; do
    if compile_unit; then
        compiled=$((compiled + 1))
    elif grep -q 'Compilation raised exception internally' "$unit_log" && echo "Object Pascal compiler crashed internally, compiling once more with -B: $source" && compile_unit -B; then
        compiled=$((compiled + 1))
    else
        failures+=("$source")
    fi
done < <(find "$source_dir" -type f -name '*.pas' -print0 | sort -z)
rm -f "$unit_log"

echo "Object Pascal units compiled: $compiled"
if [ "${#failures[@]}" -gt 0 ]; then
    echo "Object Pascal build failures: ${#failures[@]}" >&2
    printf '  %s\n' "${failures[@]}" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
fi

# Object Pascal integration s17 2026-12-08 (check strength; Tier 0-2 run their code, Teal / Hare / Sunder run every static
# initializer): compiling units alone never links or runs anything, so a run time crash (s16: without the Variants unit every
# IfThen<Variant> raised an access violation) passed. The module's units are now linked into one program, ABClinitRun, that
# uses every unit of this module (its dependencies' units come along), and the program is run: every unit initialization
# (the Java static field initializers and static blocks, in fpc's unit order) runs. The generated static part of each unit
# is try .. except TJava.ClinitLeft .. end; TJava.ClinitRan: an exception a static initializer leaves is reported
# ("Object Pascal static initializer X left exception ...") and the run continues; a crash (access violation, invalid
# pointer, variant error, abstract call, stack overflow, other hardware exception: "... crashed: ...") is counted. The
# program ends with "Object Pascal static initializers run: N left exceptions: L crashes: C". A link error, a nonzero exit,
# a timeout (OBJECT_PASCAL_RUN_TIMEOUT seconds, 300 by default), a missing final line or C > 0 fails the module.
# OBJECT_PASCAL_CLINIT_RUN=false skips the run (compile only, as before s17).
if [ "${OBJECT_PASCAL_CLINIT_RUN:-true}" != "true" ]; then
    echo "Object Pascal static initializer run skipped (OBJECT_PASCAL_CLINIT_RUN=${OBJECT_PASCAL_CLINIT_RUN})"
    exit 0
fi
if [ "$compiled" -eq 0 ]; then
    echo "Object Pascal static initializer run: no units"
    exit 0
fi
run_timeout="${OBJECT_PASCAL_RUN_TIMEOUT:-300}"
case "$run_timeout" in ''|*[!0-9]*) run_timeout=300;; esac
# The program and its executable stay out of the jar (target/pascal-clinit, beside target/classes)
case "$output_dir" in
    */classes/META-INF/pascal) run_dir="${output_dir%/classes/META-INF/pascal}/pascal-clinit" ;;
    *) run_dir="${output_dir}-clinit" ;;
esac
rm -rf "$run_dir"
mkdir -p "$run_dir"
program="$run_dir/ABClinitRun.pas"
declare -A used_units=()
used_units[javalang]=1
used_units[sysutils]=1
program_units=0
{
    echo "program ABClinitRun;"
    echo
    echo "{\$mode delphi}{\$H+}"
    echo
    echo "uses"
    printf '  SysUtils, JavaLang'
    while IFS= read -r -d '' source; do
        unit_line="$(grep -m1 -E '^unit [^;]+;' "$source")"
        [ -z "$unit_line" ] && continue
        unit_name="${unit_line#unit }"
        unit_name="${unit_name%%;*}"
        unit_name="${unit_name//[$'\r\t ']/}"
        [ -z "$unit_name" ] && continue
        unit_key="${unit_name,,}"
        [ -n "${used_units[$unit_key]:-}" ] && continue
        used_units[$unit_key]=1
        printf ',\n  %s' "$unit_name"
        program_units=$((program_units + 1))
    done < <(find "$source_dir" -type f -name '*.pas' -print0 | sort -z)
    echo ";"
    echo
    echo "begin"
    echo "  TJava.ClinitReport;"
    echo "end."
} > "$program"
echo "Object Pascal static initializer program: $program_units units"
run_failed=""
compile_program() {
    "$fpc" "$@" "${compiler_flags[@]}" "-FU$(cygpath -m "$output_dir")" "-FE$(cygpath -m "$run_dir")" "@$(cygpath -m "$unit_paths_file")" "$(cygpath -m "$program")" > "$run_dir/compile.log" 2>&1
}
# Object Pascal integration s28 2026-12-10: fpc 3.2.2 names a specialization (TArray<TGroup>) by a crc that depends on the
# compile session, so a unit recompiled as a dependency in another unit's session of the unit-by-unit pass can define a
# method under another name than a caller compiled in an earlier session uses (RTSGame: CycleTypesRTSFormInput
# TRTSFormInput.Create(TArray$1$CRC305BFB9D), NullRTSFormInputFactory called ..CRC52C18690 = the crc ImageCacheBase gives
# TArray<TBasicArrayList>; compiling the module units once more did not help, the names moved again). On an "Undefined
# symbol" link error the program is built once more with -B: every unit it uses (this module's and its dependencies') is
# compiled in that ONE session, so all names agree (RTSGame: 1029 units, 14 s). A symbol that is really missing still fails.
compile_program
program_status=$?
if [ "$program_status" != "0" ] && grep -q 'Undefined symbol' "$run_dir/compile.log"; then
    grep -E 'Undefined symbol' "$run_dir/compile.log" | head -10
    echo "Object Pascal static initializer program: undefined symbols, building the program once more with -B (one session)"
    [ -f "$output_dir/ABClinitRun.o" ] && mv -f "$output_dir/ABClinitRun.o" "$run_dir/"
    compile_program -B
    program_status=$?
fi
if [ "$program_status" = "0" ]; then
    # fpc writes the program object to the unit output directory: keep it out of the jar
    [ -f "$output_dir/ABClinitRun.o" ] && mv -f "$output_dir/ABClinitRun.o" "$run_dir/"
    if [ -f "$run_dir/ABClinitRun.exe" ]; then
        ( cd "$run_dir" && timeout "$run_timeout" ./ABClinitRun.exe > run.out 2>&1 )
        run_status=$?
        grep -E '^Object Pascal static initializer .* (left exception|crashed: )' "$run_dir/run.out" | head -60
        final_line="$(grep -E '^Object Pascal static initializers run: ' "$run_dir/run.out" | tail -1 | tr -d '\r')"
        if [ "$run_status" != "0" ]; then
            tail -20 "$run_dir/run.out"
            run_failed="exit $run_status"
            [ "$run_status" = "124" ] && run_failed="timeout after $run_timeout s"
        elif [ -z "$final_line" ]; then
            tail -20 "$run_dir/run.out"
            run_failed="no final static initializers line"
        else
            echo "$final_line"
            crashes="${final_line##*crashes: }"
            case "$crashes" in ''|*[!0-9]*) run_failed="unreadable final line";; esac
            [ -z "$run_failed" ] && [ "$crashes" != "0" ] && run_failed="$crashes crashes"
        fi
    else
        run_failed="no executable"
    fi
else
    grep -E 'Error|Fatal|Undefined symbol|undefined reference' "$run_dir/compile.log" | head -40
    [ -f "$output_dir/ABClinitRun.o" ] && mv -f "$output_dir/ABClinitRun.o" "$run_dir/"
    run_failed="program compile or link failed"
fi
if [ -n "$run_failed" ]; then
    echo "Object Pascal static initializer run failed: $run_failed" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
fi
echo "Object Pascal static initializer run: ok"
exit 0
