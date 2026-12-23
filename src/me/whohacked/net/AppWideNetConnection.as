package me.whohacked.net
{
	import flash.events.AsyncErrorEvent;
	import flash.events.IOErrorEvent;
	import flash.events.NetStatusEvent;
	import flash.events.SecurityErrorEvent;
	import flash.events.TimerEvent;
	import flash.net.NetConnection;
	import flash.utils.Timer;
	
	import me.whohacked.app.AppWideEventDispatcher_Singleton;
	import me.whohacked.events.CustomEvent;
	
	
	public class AppWideNetConnection extends NetConnection
	{
		
		public var __appWideEventDispatcher:AppWideEventDispatcher_Singleton;
		
		// the server removes a user who has not called heartbeat for more than 45 seconds
		private var __heartbeatTimer:Timer = new Timer(15000);
		
		
		
		public function AppWideNetConnection()
		{
			super();
			
			this.addEventListener(NetStatusEvent.NET_STATUS, onNetConnectionStatus, false,0,true); // listen for events from the NetConnection
			this.addEventListener(SecurityErrorEvent.SECURITY_ERROR, onSecurityError, false,0,true); // listen for SecurityError
			this.addEventListener(AsyncErrorEvent.ASYNC_ERROR, onAsyncError, false,0,true); // listen for AsyncError
			this.addEventListener(IOErrorEvent.IO_ERROR, onIOError, false,0,true); // listen for IOError
			__heartbeatTimer.addEventListener(TimerEvent.TIMER, sendHeartbeat, false,0,true);
			
			this.client = new NetConnectionClient();
			
			__appWideEventDispatcher = AppWideEventDispatcher_Singleton.getInstance();
		}
		
		
		// tell the server this user is still here, call this after logging in
		public function startHeartbeat():void
		{
			__heartbeatTimer.reset();
			__heartbeatTimer.start();
			
			sendHeartbeat();
		}
		
		
		public function stopHeartbeat():void
		{
			__heartbeatTimer.stop();
		}
		
		
		private function sendHeartbeat(event:TimerEvent=null):void
		{
			if (connected) this.call("heartbeat", null);
			
			event = null;
		}
		
		
		private function onNetConnectionStatus(event:NetStatusEvent):void
		{
			trace("AppWideNetConnection | onNCStatus->  info.level: "+event.info.level+"  info.type: "+event.type+"  info.code: "+event.info.code);
			
			__appWideEventDispatcher.dispatchEvent(new CustomEvent("onNCStatus",false,false, event.clone()));
		}
		
		
		private function onSecurityError(event:SecurityErrorEvent):void
		{
			trace("AppWideNetConnection | onSecurityError->  " + event.text);
			
			__appWideEventDispatcher.dispatchEvent(new CustomEvent("onNCStatus",false,false, event.clone()));
		}
		
		
		private function onAsyncError(event:AsyncErrorEvent):void
		{
			trace("AppWideNetConnection | onAsyncError->  " + event.error.message);
			
			//__appWideEventDispatcher.dispatchEvent(new CustomEvent("onNCStatus",false,false, event.clone()));
		}
		
		
		private function onIOError(event:IOErrorEvent):void
		{
			trace("AppWideNetConnection | onIOError->  " + event.text);
			
			__appWideEventDispatcher.dispatchEvent(new CustomEvent("onNCStatus",false,false, event.clone()));
		}
		
		
	} // end class
} // end package