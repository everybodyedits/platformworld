package
{
	import blitter.BlObject;
	import flash.display.BitmapData;
	import flash.geom.ColorTransform;
	import flash.geom.Point;

	public class MiniMap extends BlObject
	{
		private var bmd:BitmapData;

		private var playermap:BitmapData;

		private var colors:Array;

		public function MiniMap(level:String)
		{
			var cols:Array;
			var a:int;
			var row:Array = null;
			var b:int = 0;
			this.bmd = new BitmapData(mygame.worldWidth,mygame.worldHeight,false,0);
			this.playermap = new BitmapData(mygame.worldWidth,mygame.worldHeight,true,0);
			this.colors = [0,0,0,0,0,7368816,3629497,10104505,12005477,10268973,4371245,3320751,14853393,7022343,2255430,4070494,4224777,13026758,13511447,16310868,0];
			super();
			this.x = 640 - (mygame.worldWidth+5);
			this.y = 480 - (mygame.worldHeight+5);
			cols = level.split("\n");
			for(a = 0; a < cols.length; a++)
			{
				row = cols[a].split(",");
				for(b = 0; b < row.length; b++)
				{
					this.bmd.setPixel(b,a,this.colors[parseInt(row[b])]);
				}
			}
		}

		public function setTile(x:int, y:int, value:int) : void
		{
			if(x >= 0 && x < mygame.worldWidth && y >= 0 && y < mygame.worldHeight && value >= 0 && value < this.colors.length)
			{
				this.bmd.setPixel(x,y,this.colors[value]);
			}
		}

		public function showPlayer(p:Player, color:Number) : void
		{
			this.playermap.setPixel32(p.x >> 4,p.y >> 4,color);
		}

		override public function draw(target:BitmapData, ox:Number, oy:Number) : void
		{
			target.copyPixels(this.bmd,this.bmd.rect,new Point(x,y));
			target.copyPixels(this.playermap,this.playermap.rect,new Point(x,y));
			this.playermap.colorTransform(this.playermap.rect,new ColorTransform(1,1,1,1 - 1 / 64));
		}
	}
}