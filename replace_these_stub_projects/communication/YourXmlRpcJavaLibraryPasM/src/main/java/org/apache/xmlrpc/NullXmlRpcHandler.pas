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
// package org.apache.xmlrpc
unit NullXmlRpcHandler;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, BasicArrayList, XmlRpcHandler;

type
  {AB:TYPES}
  TNullXmlRpcHandler = class(TInterfacedObject, IXmlRpcHandler)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_XML_RPC_HANDLER: TNullXmlRpcHandler;
    class function abRead_NULL_XML_RPC_HANDLER: TNullXmlRpcHandler; static;
    class property NULL_XML_RPC_HANDLER: TNullXmlRpcHandler read abRead_NULL_XML_RPC_HANDLER;
    function JavaObject: TObject;
    constructor Create;
        function execute(method: string; params: TBasicArrayList): TObject; virtual;
  end;

implementation
uses
  BasicArrayListD, NullUtil;


{AB:CODE}
class procedure TNullXmlRpcHandler.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_XML_RPC_HANDLER := TNullXmlRpcHandler.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullXmlRpcHandler.abRead_NULL_XML_RPC_HANDLER: TNullXmlRpcHandler;
begin
  abInitStatics();
  Result := abValue_NULL_XML_RPC_HANDLER;
end;


function TNullXmlRpcHandler.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullXmlRpcHandler.Create;
begin
  inherited Create;
end;
    

// throws Exception
function TNullXmlRpcHandler.execute(method: string; params: TBasicArrayList): TObject;
begin
        Exit(TJava.Box(TNullUtil.getInstance().NULL_OBJECT));
end;

function abConstructTNullXmlRpcHandler: TObject;
begin
  Result := TNullXmlRpcHandler.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullXmlRpcHandler, 'org.apache.xmlrpc.NullXmlRpcHandler', @abConstructTNullXmlRpcHandler);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullXmlRpcHandler.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.apache.xmlrpc.NullXmlRpcHandler', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

