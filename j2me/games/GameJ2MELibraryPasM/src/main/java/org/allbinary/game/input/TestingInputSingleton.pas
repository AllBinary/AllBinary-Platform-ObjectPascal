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
// package org.allbinary.game.input
unit TestingInputSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Graphics, GameKeyEvent, AllBinaryGameLayer, PaintableInterface, AllBinaryLayerManager, BasicArrayList, TestInputInterface, GameInputProcessor, GameInputInterface, NamedInterface;

type
  {AB:TYPES}
  TTestingInputSingleton = class; {AB:FORWARD}
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_1 = class; {AB:FORWARD}
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_2 = class; {AB:FORWARD}
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_3 = class; {AB:FORWARD}
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_4 = class; {AB:FORWARD}
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_5 = class; {AB:FORWARD}
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_6 = class; {AB:FORWARD}
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_1 = class(TGameInputProcessor)
  public
    testInputInterface: ITestInputInterface;
    procedure InitFields;
        constructor Create(testInputInterface_: ITestInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_2 = class(TGameInputProcessor)
  public
    testInputInterface: ITestInputInterface;
    procedure InitFields;
        constructor Create(testInputInterface_: ITestInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_3 = class(TGameInputProcessor)
  public
    testInputInterface: ITestInputInterface;
    procedure InitFields;
        constructor Create(testInputInterface_: ITestInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_4 = class(TGameInputProcessor)
  public
    testInputInterface: ITestInputInterface;
    procedure InitFields;
        constructor Create(testInputInterface_: ITestInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_5 = class(TGameInputProcessor)
  public
    testInputInterface: ITestInputInterface;
    procedure InitFields;
        constructor Create(testInputInterface_: ITestInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;
  TTestingInputSingleton_Anon_initInputProcessorsForTestInput_6 = class(TGameInputProcessor)
  public
    testInputInterface: ITestInputInterface;
    procedure InitFields;
        constructor Create(testInputInterface_: ITestInputInterface);
        procedure processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent); override;
  end;
  TTestingInputSingleton = class(TAllBinaryGameLayer, IGameInputInterface, INamedInterface)
  public
    inputProcessorArray: TArray<TGameInputProcessor>;
    testInputPaintable: IPaintableInterface;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTestingInputSingleton;
    class function abRead_instance: TTestingInputSingleton; static;
    class property instance: TTestingInputSingleton read abRead_instance;
    procedure InitFields;
    function JavaObject: TObject;
        class function getInstance: TTestingInputSingleton; static;
        constructor Create;
        procedure initInputProcessors; virtual;
        procedure initInputProcessorsForTestInput(aTestInputInterface: ITestInputInterface); virtual;
        procedure processInputList(allbinaryLayerManager_: TAllBinaryLayerManager; list: TBasicArrayList); virtual;
        procedure processInput(allbinaryLayerManager_: TAllBinaryLayerManager); override;
        procedure paint(graphics_: TGraphics); override;
        function implmentsGameInputInterface: Boolean; override;
  end;

implementation
uses
  InputFactory, GameInputProcessorUtil, Canvas, RectangleFactory, NullPaintable, StringUtil, ViewPosition;


{AB:CODE}

procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_1.InitFields;
begin
  
end;
    

    constructor TTestingInputSingleton_Anon_initInputProcessorsForTestInput_1.Create(testInputInterface_: ITestInputInterface);
begin
            inherited Create();
            InitFields;
            Self.testInputInterface := testInputInterface_;
end;
    

    // throws Exception
    procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_1.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
            Self.testInputInterface.up();
end;

procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_2.InitFields;
begin
  
end;
    

    constructor TTestingInputSingleton_Anon_initInputProcessorsForTestInput_2.Create(testInputInterface_: ITestInputInterface);
begin
            inherited Create();
            InitFields;
            Self.testInputInterface := testInputInterface_;
end;
    

    // throws Exception
    procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_2.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
            Self.testInputInterface.down();
end;

procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_3.InitFields;
begin
  
end;
    

    constructor TTestingInputSingleton_Anon_initInputProcessorsForTestInput_3.Create(testInputInterface_: ITestInputInterface);
begin
            inherited Create();
            InitFields;
            Self.testInputInterface := testInputInterface_;
end;
    

    // throws Exception
    procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_3.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
            Self.testInputInterface.left();
end;

procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_4.InitFields;
begin
  
end;
    

    constructor TTestingInputSingleton_Anon_initInputProcessorsForTestInput_4.Create(testInputInterface_: ITestInputInterface);
begin
            inherited Create();
            InitFields;
            Self.testInputInterface := testInputInterface_;
end;
    

    // throws Exception
    procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_4.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
            Self.testInputInterface.right();
end;

procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_5.InitFields;
begin
  
end;
    

    constructor TTestingInputSingleton_Anon_initInputProcessorsForTestInput_5.Create(testInputInterface_: ITestInputInterface);
begin
            inherited Create();
            InitFields;
            Self.testInputInterface := testInputInterface_;
end;
    

    // throws Exception
    procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_5.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
            Self.testInputInterface.strafeLeft();
end;

procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_6.InitFields;
begin
  
end;
    

    constructor TTestingInputSingleton_Anon_initInputProcessorsForTestInput_6.Create(testInputInterface_: ITestInputInterface);
begin
            inherited Create();
            InitFields;
            Self.testInputInterface := testInputInterface_;
end;
    

    // throws Exception
    procedure TTestingInputSingleton_Anon_initInputProcessorsForTestInput_6.processEvent(allbinaryLayerManager_: TAllBinaryLayerManager; gameKeyEvent_: TGameKeyEvent);
begin
            Self.testInputInterface.strafeRight();
end;

procedure TTestingInputSingleton.InitFields;
begin
  Self.inputProcessorArray := TJava.NewArray<TGameInputProcessor>(TInputFactory.getInstance().MAX);
  Self.testInputPaintable := TNullPaintable.getInstance();
end;
class procedure TTestingInputSingleton.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTestingInputSingleton.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTestingInputSingleton.abRead_instance: TTestingInputSingleton;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TTestingInputSingleton.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TTestingInputSingleton.getInstance: TTestingInputSingleton;
begin
        Exit(TTestingInputSingleton.instance);
end;
    

constructor TTestingInputSingleton.Create;
begin
        inherited Create(TStringUtil.getInstance().EMPTY_STRING, TRectangleFactory.SINGLETON, TViewPosition.getInstanceD());
        InitFields;
        TGameInputProcessorUtil.init(Self.inputProcessorArray);
end;
    

procedure TTestingInputSingleton.initInputProcessors;
begin
end;
    

procedure TTestingInputSingleton.initInputProcessorsForTestInput(aTestInputInterface: ITestInputInterface);
var
  testInputInterface_: ITestInputInterface;
begin
        testInputInterface_ := aTestInputInterface;
        Self.testInputPaintable := testInputInterface_;
        Self.inputProcessorArray[TCanvas.UP] := TTestingInputSingleton_Anon_initInputProcessorsForTestInput_1.Create(testInputInterface_);
        Self.inputProcessorArray[TCanvas.DOWN] := TTestingInputSingleton_Anon_initInputProcessorsForTestInput_2.Create(testInputInterface_);
        Self.inputProcessorArray[TCanvas.LEFT] := TTestingInputSingleton_Anon_initInputProcessorsForTestInput_3.Create(testInputInterface_);
        Self.inputProcessorArray[TCanvas.RIGHT] := TTestingInputSingleton_Anon_initInputProcessorsForTestInput_4.Create(testInputInterface_);
        Self.inputProcessorArray[TCanvas.KEY_NUM7] := TTestingInputSingleton_Anon_initInputProcessorsForTestInput_5.Create(testInputInterface_);
        Self.inputProcessorArray[TCanvas.KEY_NUM9] := TTestingInputSingleton_Anon_initInputProcessorsForTestInput_6.Create(testInputInterface_);
        TGameInputProcessorUtil.init(Self.inputProcessorArray);
end;
    

// throws Exception
procedure TTestingInputSingleton.processInputList(allbinaryLayerManager_: TAllBinaryLayerManager; list: TBasicArrayList);
var
  key: Integer;
  gameKeyEvent_: TGameKeyEvent;
  size: Integer;
  index: Integer;
begin
    TJava.MonitorEnter(Self);
    try
        key := 0;
        
        size := list.size();
        for index := 0 to size - 1 do begin
            gameKeyEvent_ := (TGameKeyEvent(TJava.ToObject(list.objectArray[index])));
            key := gameKeyEvent_.getKey();
            Self.inputProcessorArray[key].processEvent(allbinaryLayerManager_, TGameKeyEvent.NONE);
        end;
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

// throws Exception
procedure TTestingInputSingleton.processInput(allbinaryLayerManager_: TAllBinaryLayerManager);
begin
    TJava.MonitorEnter(Self);
    try
        Self.processInputList(allbinaryLayerManager_, Self.getGameKeyEventList());
        Self.getGameKeyEventList().clear();
    finally
    TJava.MonitorExit(Self);
    end;
end;
    

procedure TTestingInputSingleton.paint(graphics_: TGraphics);
begin
        Self.testInputPaintable.paint(graphics_);
end;
    

function TTestingInputSingleton.implmentsGameInputInterface: Boolean;
begin
        Exit(True);
end;

function abConstructTTestingInputSingleton: TObject;
begin
  Result := TTestingInputSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTestingInputSingleton, 'org.allbinary.game.input.TestingInputSingleton', @abConstructTTestingInputSingleton);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTestingInputSingleton.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.TestingInputSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

