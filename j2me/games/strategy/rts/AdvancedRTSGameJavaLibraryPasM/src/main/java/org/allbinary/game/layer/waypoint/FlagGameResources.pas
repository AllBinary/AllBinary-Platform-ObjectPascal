{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
unit FlagGameResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicGameResources;

type
  {AB:TYPES}
  TFlagGameResources = class(TBasicGameResources)
  public
    NAME: string;
    RESOURCE_ICON_ANIMATION: string;
    RESOURCE_ICON_BUILD: string;
    RESOURCE_ICON: string;
    ICON_SIZE: string;
    class var ICON: string;
    class var BUILD: string;
    class var DESTROY: string;
    class var ICON_BUILD: string;
    procedure InitFields;
        constructor Create;
        procedure append(ROOT: string; sizeString: string); override;
  end;

implementation
uses
  GameGraphicsResourceUtil, StringUtil;


{AB:CODE}

procedure TFlagGameResources.InitFields;
begin
  Self.NAME := TStringUtil.getInstance().EMPTY_STRING;
  Self.RESOURCE_ICON_ANIMATION := TStringUtil.getInstance().EMPTY_STRING;
  Self.RESOURCE_ICON_BUILD := TStringUtil.getInstance().EMPTY_STRING;
  Self.RESOURCE_ICON := TStringUtil.getInstance().EMPTY_STRING;
  Self.ICON_SIZE := '_64_by_64.png';
end;
    

constructor TFlagGameResources.Create;
begin
    inherited Create;
    InitFields;
end;
    

// throws Exception
procedure TFlagGameResources.append(ROOT: string; sizeString: string);
var
  string_: string;
begin
        inherited append(ROOT, sizeString);
        string_ := TGameGraphicsResourceUtil.getInstance().getName();
        TBasicGameResources.stringBuffer.delete_(0, TBasicGameResources.stringBuffer.length());
        TBasicGameResources.stringBuffer.append(ROOT);
        TBasicGameResources.stringBuffer.append(TFlagGameResources.DESTROY);
        TBasicGameResources.stringBuffer.append(string_);
        TBasicGameResources.stringBuffer.append(sizeString);
        Self.RESOURCE_DESTROY := TJava.ToString(TBasicGameResources.stringBuffer);
        TBasicGameResources.stringBuffer.delete_(0, TBasicGameResources.stringBuffer.length());
        TBasicGameResources.stringBuffer.append(TFlagGameResources.ICON);
        TBasicGameResources.stringBuffer.append(ROOT);
        Self.RESOURCE_ICON_ANIMATION := TJava.ToString(TBasicGameResources.stringBuffer);
        TBasicGameResources.stringBuffer.delete_(0, TBasicGameResources.stringBuffer.length());
        TBasicGameResources.stringBuffer.append(ROOT);
        TBasicGameResources.stringBuffer.append(TFlagGameResources.ICON);
        TBasicGameResources.stringBuffer.append(string_);
        TBasicGameResources.stringBuffer.append(Self.ICON_SIZE);
        Self.RESOURCE_ICON := TJava.ToString(TBasicGameResources.stringBuffer);
        TBasicGameResources.stringBuffer.delete_(0, TBasicGameResources.stringBuffer.length());
        TBasicGameResources.stringBuffer.append(ROOT);
        TBasicGameResources.stringBuffer.append(TFlagGameResources.ICON_BUILD);
        TBasicGameResources.stringBuffer.append(string_);
        TBasicGameResources.stringBuffer.append(Self.ICON_SIZE);
        Self.RESOURCE_ICON_BUILD := TJava.ToString(TBasicGameResources.stringBuffer);
end;

function abConstructTFlagGameResources: TObject;
begin
  Result := TFlagGameResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFlagGameResources, 'org.allbinary.game.layer.waypoint.FlagGameResources', @abConstructTFlagGameResources);
  try
  TFlagGameResources.ICON := '_icon';
  TFlagGameResources.BUILD := '_build';
  TFlagGameResources.DESTROY := '_destroy';
  TFlagGameResources.ICON_BUILD := '_icon' + TFlagGameResources.BUILD;
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.FlagGameResources', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

