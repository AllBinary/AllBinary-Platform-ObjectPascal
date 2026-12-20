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
// package org.allbinary.graphics.form
unit TempHorizontalItemIndexDx;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABCustomItem, ScrollCurrentSelectionForm, ItemIndexDx;

type
  {AB:TYPES}
  TTempHorizontalItemIndexDx = class(TItemIndexDx)
  public
    scrollCurrentSelectionForm: TScrollCurrentSelectionForm;
    procedure InitFields;
        constructor Create(scrollCurrentSelectionForm_: TScrollCurrentSelectionForm);
        function getDx(index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer; override;
  end;

implementation

{AB:CODE}

procedure TTempHorizontalItemIndexDx.InitFields;
begin
  
end;
    

constructor TTempHorizontalItemIndexDx.Create(scrollCurrentSelectionForm_: TScrollCurrentSelectionForm);
begin
    inherited Create;
    InitFields;
        Self.scrollCurrentSelectionForm := scrollCurrentSelectionForm_;
end;
    

// throws Exception
function TTempHorizontalItemIndexDx.getDx(index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer;
begin
        Exit(Self.scrollCurrentSelectionForm.getXTempHorizontalForm(index, item, dx, dy));
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTempHorizontalItemIndexDx, 'org.allbinary.graphics.form.TempHorizontalItemIndexDx', nil);
  TJava.ClinitRan;
  {AB:END}

end.

