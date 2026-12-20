{
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer
unit SteeringVisitor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, Visitor;

type
  {AB:TYPES}
  TSteeringVisitor = class(TVisitor)
  public
    list: TBasicArrayList;
    procedure InitFields;
    constructor Create;
        function getList: TBasicArrayList; virtual;
  end;

implementation
uses
  BasicArrayListD;


{AB:CODE}

procedure TSteeringVisitor.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
end;

constructor TSteeringVisitor.Create;
begin
  inherited Create;
  InitFields;
end;
    

function TSteeringVisitor.getList: TBasicArrayList;
begin
        Exit(Self.list);
end;

function abConstructTSteeringVisitor: TObject;
begin
  Result := TSteeringVisitor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSteeringVisitor, 'org.allbinary.game.layer.SteeringVisitor', @abConstructTSteeringVisitor);
  TJava.ClinitRan;
  {AB:END}

end.

