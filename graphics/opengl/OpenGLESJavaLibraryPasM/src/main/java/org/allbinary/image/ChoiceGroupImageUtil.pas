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
// package org.allbinary.image
unit ChoiceGroupImageUtil;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL, Graphics;

type
  {AB:TYPES}
  TChoiceGroupImageUtil = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TChoiceGroupImageUtil;
    class function abRead_instance: TChoiceGroupImageUtil; static;
    class property instance: TChoiceGroupImageUtil read abRead_instance;
    constructor Create;
        class function getInstance: TChoiceGroupImageUtil; static;
        procedure init; virtual;
        procedure update(gl_: IGL); overload; virtual;
        procedure update(graphics_: TGraphics); overload; virtual;
  end;

implementation
uses
  PreResourceImageUtil, ChoiceGroupImageFactory, Image, OpenGLFeatureFactory, Features;


{AB:CODE}
class procedure TChoiceGroupImageUtil.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TChoiceGroupImageUtil.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TChoiceGroupImageUtil.abRead_instance: TChoiceGroupImageUtil;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TChoiceGroupImageUtil.Create;
begin
  inherited Create;
end;
    

class function TChoiceGroupImageUtil.getInstance: TChoiceGroupImageUtil;
begin
        Exit(TChoiceGroupImageUtil.instance);
end;
    

procedure TChoiceGroupImageUtil.init;
var
  features_: TFeatures;
  choiceGroupFactory: TChoiceGroupImageFactory;
  imageArray: TArray<TImage>;
  preResourceImageUtil_: TPreResourceImageUtil;
  size: Integer;
  index: Integer;
begin
        features_ := TFeatures.getInstance();
        choiceGroupFactory := TChoiceGroupImageFactory.getInstance();
        imageArray := choiceGroupFactory.getImageArray();
        if features_.isDefault(TOpenGLFeatureFactory.getInstance().OPENGL) then begin
            preResourceImageUtil_ := TPreResourceImageUtil.getInstance();
            size := System.Length(imageArray);
            for index := 0 to size - 1 do begin
                imageArray[index] := preResourceImageUtil_.encapsulate(imageArray[index]);
            end;
            choiceGroupFactory.init(imageArray);
        end;
end;
    

procedure TChoiceGroupImageUtil.update(gl_: IGL);
var
  features_: TFeatures;
  choiceGroupFactory: TChoiceGroupImageFactory;
  imageArray: TArray<TImage>;
  preResourceImageUtil_: TPreResourceImageUtil;
  size: Integer;
  index: Integer;
begin
        features_ := TFeatures.getInstance();
        choiceGroupFactory := TChoiceGroupImageFactory.getInstance();
        imageArray := choiceGroupFactory.getImageArray();
        if features_.isDefault(TOpenGLFeatureFactory.getInstance().OPENGL) then begin
            preResourceImageUtil_ := TPreResourceImageUtil.getInstance();
            size := System.Length(imageArray);
            for index := 0 to size - 1 do begin
                preResourceImageUtil_.updateGL(gl_, imageArray[index]);
            end;
        end;
        choiceGroupFactory.init(imageArray);
end;
    

procedure TChoiceGroupImageUtil.update(graphics_: TGraphics);
var
  features_: TFeatures;
  choiceGroupFactory: TChoiceGroupImageFactory;
  imageArray: TArray<TImage>;
  preResourceImageUtil_: TPreResourceImageUtil;
  size: Integer;
  index: Integer;
begin
        features_ := TFeatures.getInstance();
        choiceGroupFactory := TChoiceGroupImageFactory.getInstance();
        imageArray := choiceGroupFactory.getImageArray();
        if features_.isDefault(TOpenGLFeatureFactory.getInstance().OPENGL) then begin
            preResourceImageUtil_ := TPreResourceImageUtil.getInstance();
            size := System.Length(imageArray);
            for index := 0 to size - 1 do begin
                preResourceImageUtil_.update(graphics_, imageArray[index]);
            end;
        end;
        choiceGroupFactory.init(imageArray);
end;

function abConstructTChoiceGroupImageUtil: TObject;
begin
  Result := TChoiceGroupImageUtil.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TChoiceGroupImageUtil, 'org.allbinary.image.ChoiceGroupImageUtil', @abConstructTChoiceGroupImageUtil);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TChoiceGroupImageUtil.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.image.ChoiceGroupImageUtil', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

