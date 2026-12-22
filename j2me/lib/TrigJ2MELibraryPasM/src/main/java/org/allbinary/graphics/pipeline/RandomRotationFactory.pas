{

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.pipeline
unit RandomRotationFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, MyRandomFactory, AngleFactory, BasicArrayList;

type
  {AB:TYPES}
  TRandomRotationFactory = class(TObject)
  public
    myRandomFactory: TMyRandomFactory;
    angleFactory: TAngleFactory;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TRandomRotationFactory;
    class function abRead_instance: TRandomRotationFactory; static;
    class property instance: TRandomRotationFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TRandomRotationFactory; static;
        function getInstanceList(vector: TBasicArrayList; howMuch: Integer): TBasicArrayList; virtual;
        function getNextRandomAngle(howMuch: Integer): Integer; virtual;
  end;

implementation
uses
  BasicGraphicsPipeline;


{AB:CODE}

procedure TRandomRotationFactory.InitFields;
begin
  Self.myRandomFactory := TMyRandomFactory.getInstance();
  Self.angleFactory := TAngleFactory.getInstance();
end;
class procedure TRandomRotationFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TRandomRotationFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TRandomRotationFactory.abRead_instance: TRandomRotationFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TRandomRotationFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TRandomRotationFactory.getInstance: TRandomRotationFactory;
begin
        Exit(TRandomRotationFactory.instance);
end;
    

// throws Exception
function TRandomRotationFactory.getInstanceList(vector: TBasicArrayList; howMuch: Integer): TBasicArrayList;
var
  graphicsPipe: TBasicGraphicsPipeline;
begin
        graphicsPipe := nil;
    try
        graphicsPipe.Free; graphicsPipe := nil; graphicsPipe := TBasicGraphicsPipeline.Create(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.rotateToAngle(Self.angleFactory.getAt(Self.getNextRandomAngle(howMuch)));
        Exit(graphicsPipe.getMatrix());
    finally
        graphicsPipe.Free;
    end;
end;
    

function TRandomRotationFactory.getNextRandomAngle(howMuch: Integer): Integer;
begin
        Exit(Self.myRandomFactory.getNextInt((howMuch) * (10)));
end;

function abConstructTRandomRotationFactory: TObject;
begin
  Result := TRandomRotationFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TRandomRotationFactory, 'org.allbinary.graphics.pipeline.RandomRotationFactory', @abConstructTRandomRotationFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TRandomRotationFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.pipeline.RandomRotationFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

