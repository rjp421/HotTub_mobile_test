package me.whohacked.util
{
	
	import flash.system.Capabilities;
	
	import mx.core.DPIClassification;
	import mx.core.RuntimeDPIProvider;
	
	
	
	public class DPITestClass extends RuntimeDPIProvider
	{
		
		
		public function DPITestClass()
		{
			super();
		}
		
		
		// the narrowest the app can be, 4 small cams next to each other (in 320 DPI pixels)
		private static const MIN_APP_WIDTH:Number = 660;
		
		
		// the app is made for 320 DPI (applicationDPI), Flex makes everything runtimeDPI / 320 times larger
		override public function get runtimeDPI():Number
		{
			var dpi:Number = classify(Capabilities.screenDPI);
			
			// the simulator reports the size of the computer's screen
			if ((Capabilities.os.indexOf("Windows") == -1) && (Capabilities.os.indexOf("Mac OS") == -1))
			{
				// use a smaller scale if the app would not fit, like when "display size" is turned up in Android
				var screenWidth:Number = Math.min(Capabilities.screenResolutionX, Capabilities.screenResolutionY);
				
				while ((dpi > DPIClassification.DPI_160) && (screenWidth * 320 / dpi < MIN_APP_WIDTH))
					dpi = nextLower(dpi);
			}
			
			trace("DPITestClass | get runtimeDPI->  screenDPI: "+Capabilities.screenDPI+"  RETURNING: "+dpi);
			
			return dpi;
		}
		
		
		private static function classify(screenDPI:Number):Number
		{
			if (screenDPI < 200) return DPIClassification.DPI_160;
			if (screenDPI <= 280) return DPIClassification.DPI_240;
			if (screenDPI <= 400) return DPIClassification.DPI_320;
			if (screenDPI <= 560) return DPIClassification.DPI_480;
			
			return DPIClassification.DPI_640;
		}
		
		
		private static function nextLower(dpi:Number):Number
		{
			switch (dpi)
			{
				case DPIClassification.DPI_640: return DPIClassification.DPI_480;
				case DPIClassification.DPI_480: return DPIClassification.DPI_320;
				case DPIClassification.DPI_320: return DPIClassification.DPI_240;
			}
			
			return DPIClassification.DPI_160;
		}
		
		
		
	}// end class
}// end package