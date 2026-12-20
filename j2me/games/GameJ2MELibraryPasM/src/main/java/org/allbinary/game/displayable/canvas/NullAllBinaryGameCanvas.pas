{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
unit NullAllBinaryGameCanvas;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Command, CommandListener, AllBinaryGameLayerManager, AllBinaryGameCanvasInterface, DisplayableInterface;

type
  {AB:TYPES}
  TNullAllBinaryGameCanvas = class(TInterfacedObject, IAllBinaryGameCanvasInterface, IDisplayableInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_ALLBINARY_GAME_CANVAS: TNullAllBinaryGameCanvas;
    class function abRead_NULL_ALLBINARY_GAME_CANVAS: TNullAllBinaryGameCanvas; static;
    class property NULL_ALLBINARY_GAME_CANVAS: TNullAllBinaryGameCanvas read abRead_NULL_ALLBINARY_GAME_CANVAS;
    function JavaObject: TObject;
    constructor Create;
        function getLayerManager: TAllBinaryGameLayerManager; virtual;
        procedure addCommand(cmd: TCommand); virtual;
        function getHeight: Integer; virtual;
        function getWidth: Integer; virtual;
        procedure removeCommand(cmd: TCommand); virtual;
        procedure setCommandListener(l: ICommandListener); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullAllBinaryGameCanvas.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_ALLBINARY_GAME_CANVAS := TNullAllBinaryGameCanvas.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullAllBinaryGameCanvas.abRead_NULL_ALLBINARY_GAME_CANVAS: TNullAllBinaryGameCanvas;
begin
  abInitStatics();
  Result := abValue_NULL_ALLBINARY_GAME_CANVAS;
end;


function TNullAllBinaryGameCanvas.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullAllBinaryGameCanvas.Create;
begin
  inherited Create;
end;
    

function TNullAllBinaryGameCanvas.getLayerManager: TAllBinaryGameLayerManager;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullAllBinaryGameCanvas.addCommand(cmd: TCommand);
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullAllBinaryGameCanvas.getHeight: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

function TNullAllBinaryGameCanvas.getWidth: Integer;
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullAllBinaryGameCanvas.removeCommand(cmd: TCommand);
begin
        raise SysUtils.Exception.Create('');
end;
    

procedure TNullAllBinaryGameCanvas.setCommandListener(l: ICommandListener);
begin
        raise SysUtils.Exception.Create('');
end;

function abConstructTNullAllBinaryGameCanvas: TObject;
begin
  Result := TNullAllBinaryGameCanvas.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullAllBinaryGameCanvas, 'org.allbinary.game.displayable.canvas.NullAllBinaryGameCanvas', @abConstructTNullAllBinaryGameCanvas);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullAllBinaryGameCanvas.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.NullAllBinaryGameCanvas', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

