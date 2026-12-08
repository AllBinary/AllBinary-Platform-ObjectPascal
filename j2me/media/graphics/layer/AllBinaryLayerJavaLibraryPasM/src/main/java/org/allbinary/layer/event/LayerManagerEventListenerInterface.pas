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
// package org.allbinary.layer.event
unit LayerManagerEventListenerInterface;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, EventListenerInterface, LayerManagerEvent;

type
  {AB:TYPES}
  ILayerManagerEventListenerInterface = interface(IEventListenerInterface) ['ILayerManagerEventListenerInterface']
        procedure onCreateLayerManagerEvent(layerManagerEvent_: TLayerManagerEvent);
        procedure onDeleteLayerManagerEvent(layerManagerEvent_: TLayerManagerEvent);
  end;
  TLayerManagerEventListenerInterface = ILayerManagerEventListenerInterface;

implementation

{AB:CODE}

initialization
  {AB:INITIALIZATION}
  TJava.ClinitRan;
  {AB:END}

end.

