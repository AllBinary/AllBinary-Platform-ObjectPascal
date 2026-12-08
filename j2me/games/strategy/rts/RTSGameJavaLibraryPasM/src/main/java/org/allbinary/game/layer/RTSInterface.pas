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
unit RTSInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  IRTSInterface = interface(IJavaObject) ['IRTSInterface']
        function isSelfUpgradeable: Boolean;
        function isCompleted: Boolean;
        function getPercentComplete: Integer;
        function getLevel: Integer;
        function getMaxLevel: Integer;
        function getCost: Integer;
        procedure downgrade;
        function getDowngradeCost: Integer;
        function isDowngradeable: Boolean;
        function getUpgradeCost: Integer;
        function isUpgradeable: Boolean;
        procedure upgrade;
  end;
  TRTSInterface = IRTSInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

