package me.whohacked.util
{
	
	import flash.media.Camera;
	import flash.media.CameraPosition;
	import flash.media.Video;
	import flash.system.Capabilities;
	
	import me.whohacked.app.AppWide_Singleton;
	
	
	
	// on Android the picture from the camera is only upright in landscape, in portrait it is sideways.
	// AIR can not rotate the camera itself, so the Video showing it has to be rotated instead
	public class CameraRotation
	{
		
		
		// how much a Video showing this device's camera has to be rotated right now (0, 90 or -90)
		public static function getRotation(camera:Camera):Number
		{
			if (!camera) return 0;
			
			if (Capabilities.version.indexOf("AND") != 0) return 0;
			
			if (!AppWide_Singleton.getInstance().appInfoObj.isPortrait) return 0;
			
			if (camera.position == CameraPosition.FRONT) return -90;
			if (camera.position == CameraPosition.BACK) return 90;
			
			return 0;
		}
		
		
		// rotate the video and show the whole picture in the middle of the area
		public static function rotateVideo(video:Video, areaWidth:Number, areaHeight:Number, rotation:Number):void
		{
			video.rotation = 0;
			
			if ((rotation != 90) && (rotation != -90))
			{
				video.x = 0;
				video.y = 0;
				video.width = areaWidth;
				video.height = areaHeight;
				return;
			}
			
			// the picture is now as tall as the area, and keeps its shape
			var videoWidth:Number = areaHeight;
			var videoHeight:Number = areaHeight * areaHeight / areaWidth;
			
			video.width = videoWidth;
			video.height = videoHeight;
			video.rotation = rotation;
			
			// it rotates around its top left corner, so move it back into the area
			if (rotation == 90)
			{
				video.x = (areaWidth + videoHeight) / 2;
				video.y = 0;
			} else {
				video.x = (areaWidth - videoHeight) / 2;
				video.y = areaHeight;
			}
		}
		
		
		
	}// end class
}// end package
