{
 
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
unit EndLevelNoBuildingSelectedTouchButtonsBuilder;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, LogUtil, TouchButtonsListBuilder;

type
  {AB:TYPES}
  TEndLevelNoBuildingSelectedTouchButtonsBuilder = class(TTouchButtonsListBuilder)
  public
    logUtil: TLogUtil;
    procedure InitFields;
    constructor Create;
        function getList: TBasicArrayList; override;
  end;

implementation
uses
  BasicTouchButtonsBuilder, BuildingScrollTouchButtonsBuilder, BasicArrayListD, BasicArrayListUtil;


{AB:CODE}

procedure TEndLevelNoBuildingSelectedTouchButtonsBuilder.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;

constructor TEndLevelNoBuildingSelectedTouchButtonsBuilder.Create;
begin
  inherited Create;
  InitFields;
end;
    

function TEndLevelNoBuildingSelectedTouchButtonsBuilder.getList: TBasicArrayList;
var
  list: TBasicArrayList;
begin
        try
            Self.logUtil.putF(Self.commonStrings.START, TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_);
            list := TBasicArrayListD.Create();
            list.addAllList(TBasicTouchButtonsBuilder.Create().getList());
            list.addAllList(TBuildingScrollTouchButtonsBuilder.Create().getList());
            Self.addList(list);
            Exit(list);
        except
            on e: SysUtils.Exception do begin
            Self.logUtil.put(Self.commonStrings.EXCEPTION, TJava.Box(Self), Self.commonStrings.CONSTRUCTOR_, TJava.Box(e));
            Exit(TBasicArrayListUtil.getInstance().getImmutableInstance());
            end;
        end;
end;

function abConstructTEndLevelNoBuildingSelectedTouchButtonsBuilder: TObject;
begin
  Result := TEndLevelNoBuildingSelectedTouchButtonsBuilder.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TEndLevelNoBuildingSelectedTouchButtonsBuilder, 'org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder', @abConstructTEndLevelNoBuildingSelectedTouchButtonsBuilder);
  TJava.ClinitRan;
  {AB:END}

end.

