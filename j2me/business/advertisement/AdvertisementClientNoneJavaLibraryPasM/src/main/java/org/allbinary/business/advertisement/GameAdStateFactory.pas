// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
unit GameAdStateFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GameAdState, SoftwareInformation, GameAdStateBase, GameAdStateFactoryInterface;

type
  {AB:TYPES}
  TGameAdStateFactory = class(TInterfacedObject, IGameAdStateFactoryInterface)
  public
    gameAdStateArray: TArray<TGameAdState>;
    gameAdState: TGameAdState;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameAdStateFactory;
    class function abRead_instance: TGameAdStateFactory; static;
    class property instance: TGameAdStateFactory read abRead_instance;
    procedure InitFields;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TGameAdStateFactory; static;
        function getCurrentInstance: TGameAdState; virtual;
        function getInstanceForApp(softwareInformation_: TSoftwareInformation): TGameAdStateBase; virtual;
        function isEnabled: Boolean; virtual;
  end;

implementation
uses
  AppNameLicensingAdConfiguration;


{AB:CODE}

procedure TGameAdStateFactory.InitFields;
begin
  Self.gameAdStateArray := TArray<TGameAdState>.Create(TGameAdState.Create(TAppNameLicensingAdConfiguration.Create()));
  Self.gameAdState := Self.gameAdStateArray[0];
end;
class procedure TGameAdStateFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameAdStateFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameAdStateFactory.abRead_instance: TGameAdStateFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TGameAdStateFactory.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TGameAdStateFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameAdStateFactory.getInstance: TGameAdStateFactory;
begin
        Exit(TGameAdStateFactory.instance);
end;
    

function TGameAdStateFactory.getCurrentInstance: TGameAdState;
begin
        Exit(Self.gameAdState);
end;
    

// throws Exception
function TGameAdStateFactory.getInstanceForApp(softwareInformation_: TSoftwareInformation): TGameAdStateBase;
begin
        Self.gameAdState := Self.gameAdStateArray[0];
        Exit(Self.gameAdStateArray[0]);
end;
    

function TGameAdStateFactory.isEnabled: Boolean;
begin
        Exit(False);
end;

function abConstructTGameAdStateFactory: TObject;
begin
  Result := TGameAdStateFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameAdStateFactory, 'org.allbinary.business.advertisement.GameAdStateFactory', @abConstructTGameAdStateFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameAdStateFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.business.advertisement.GameAdStateFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

