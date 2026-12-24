package blitter
{
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.geom.Point;
	import flash.geom.Rectangle;

	public class BlTilemap extends BlObject
	{
		protected var rect:Rectangle;

		protected var bmd:BitmapData;

		protected var size:int;

		protected var map:Array;

		protected var hitOffset:int;

		public function BlTilemap(bitmap:Bitmap, hitOffset:int = 1)
		{
			super();
			this.bmd = bitmap.bitmapData;
			this.rect = new Rectangle(0,0,this.bmd.height,this.bmd.height);
			this.size = this.bmd.height;
			this.hitOffset = hitOffset;
		}

		public function setMapArray(map:Array) : void
		{
			this.map = map;
			height = map.length;
			width = map[0].length;
		}

		public function setMapString(smap:String) : void
		{
			var row:Array = null;
			var rowa:Array = null;
			var b:int = 0;
			var rows:Array = smap.split("\n");
			var map:Array = new Array();
			for(var a:int = 0; a < rows.length; a++)
			{
				row = rows[a].split(",");
				rowa = [];
				map.push(rowa);
				for(b = 0; b < row.length; b++)
				{
					rowa.push(parseInt(row[b]));
				}
			}
			this.setMapArray(map);
		}

		public function overlaps(o:BlObject) : Boolean
		{
			var b:int = 0;
			var ox:Number = o.x / this.size;
			var oy:Number = o.y / this.size;
			for(var a:int = oy; a < oy + (o.width - 1) / this.size; a++)
			{
				for(b = ox; b < ox + (o.height - 1) / this.size; b++)
				{
					if(this.map[a >> 0] != null)
					{
						if(this.map[a >> 0][b >> 0] >= this.hitOffset)
						{
							return true;
						}
					}
				}
			}
			return false;
		}

		public function setTile(x:int, y:int, frame:int) : void
		{
			if(this.map[y] != null)
			{
				if(this.map[y][x] != null)
				{
					this.map[y][x] = frame;
				}
			}
		}

		public function getTile(x:int, y:int) : int
		{
			if(this.map[y] != null)
			{
				if(this.map[y][x] != null)
				{
					return this.map[y][x];
				}
			}
			return 0;
		}

		override public function draw(target:BitmapData, ox:Number, oy:Number) : void
		{
			var row:Array = null;
			var b:int = 0;
			var type:int = 0;
			var ix:Number = ox >> 0;
			var iy:Number = oy >> 0;
			var starty:int = -oy / this.size;
			var startx:int = -ox / this.size;
			var endy:int = starty + Bl.height / this.size + 1;
			var endx:int = startx + Bl.width / this.size + 1;
			if(starty < 0)
			{
				starty = 0;
			}
			if(startx < 0)
			{
				startx = 0;
			}
			if(endy > height)
			{
				endy = height;
			}
			if(endx > width)
			{
				endx = width;
			}
			for(var a:int = starty; a < endy; a++)
			{
				row = this.map[a] as Array;
				for(b = startx; b < endx; b++)
				{
					type = int(row[b]);
					this.rect.x = type * this.size;
					target.copyPixels(this.bmd,this.rect,new Point(b * this.size + ix,a * this.size + iy));
				}
			}
		}
	}
}