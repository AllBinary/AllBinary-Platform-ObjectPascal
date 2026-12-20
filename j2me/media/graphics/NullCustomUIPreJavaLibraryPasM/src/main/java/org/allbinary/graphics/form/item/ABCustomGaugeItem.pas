// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
unit ABCustomGaugeItem;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicColor, ABCustomItem;

type
  {AB:TYPES}
  TABCustomGaugeItem = class(TABCustomItem)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_GAUGE_ITEM: TABCustomGaugeItem;
    class function abRead_NULL_GAUGE_ITEM: TABCustomGaugeItem; static;
    class property NULL_GAUGE_ITEM: TABCustomGaugeItem read abRead_NULL_GAUGE_ITEM;
        constructor Create(label_: string; maxValue: Integer; initialValue: Integer; backgroundBasicColor: TBasicColor; foregroundBasicColor: TBasicColor);
  end;

implementation
uses
  BasicColorFactory, StringUtil;


{AB:CODE}
class procedure TABCustomGaugeItem.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_GAUGE_ITEM := TABCustomGaugeItem.Create(TStringUtil.getInstance().EMPTY_STRING, 1, 0, TBasicColorFactory.getInstance().BLACK, TBasicColorFactory.getInstance().WHITE);
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TABCustomGaugeItem.abRead_NULL_GAUGE_ITEM: TABCustomGaugeItem;
begin
  abInitStatics();
  Result := abValue_NULL_GAUGE_ITEM;
end;

    

constructor TABCustomGaugeItem.Create(label_: string; maxValue: Integer; initialValue: Integer; backgroundBasicColor: TBasicColor; foregroundBasicColor: TBasicColor);
begin
        inherited Create(label_, backgroundBasicColor, foregroundBasicColor);
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TABCustomGaugeItem, 'org.allbinary.graphics.form.item.ABCustomGaugeItem', nil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TABCustomGaugeItem.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.form.item.ABCustomGaugeItem', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

