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
unit ScrollSelectionFormTempHorizontalDx;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABCustomItem, ScrollSelectionForm, ItemIndexDx;

type
  {AB:TYPES}
  TScrollSelectionFormTempHorizontalDx = class(TItemIndexDx)
  public
    scrollSelectionForm: TScrollSelectionForm;
    procedure InitFields;
        constructor Create(scrollSelectionForm_: TScrollSelectionForm);
        function getDx(index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer; override;
  end;

implementation

{AB:CODE}

procedure TScrollSelectionFormTempHorizontalDx.InitFields;
begin
  
end;
    

constructor TScrollSelectionFormTempHorizontalDx.Create(scrollSelectionForm_: TScrollSelectionForm);
begin
    inherited Create;
    InitFields;
        Self.scrollSelectionForm := scrollSelectionForm_;
end;
    

// throws Exception
function TScrollSelectionFormTempHorizontalDx.getDx(index: Integer; item: TABCustomItem; dx: Integer; dy: Integer): Integer;
begin
        Exit(Self.scrollSelectionForm.getSelectedIndexForPointTempHorizontalDx(index, item, dx, dy));
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScrollSelectionFormTempHorizontalDx, 'org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalDx', nil);
  TJava.ClinitRan;
  {AB:END}

end.

