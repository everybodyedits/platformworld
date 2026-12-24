package blitter
{
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.geom.Point;
	import flash.geom.Rectangle;

	public class BlSprite extends BlObject
	{
		protected var rect:Rectangle;

		protected var bmd:BitmapData;

		protected var size:int;

		public function BlSprite(bitmap:Bitmap)
		{
			super();
			this.bmd = bitmap.bitmapData;
			this.rect = new Rectangle(0,0,this.bmd.height,this.bmd.height);
			this.size = this.bmd.height;
			width = this.size;
			height = this.size;
		}

		public function set frame(f:int) : void
		{
			this.rect.x = f * this.size;
		}

		public function get frame() : int
		{
			return this.rect.x / this.size;
		}

		override public function draw(target:BitmapData, ox:Number, oy:Number) : void
		{
			target.copyPixels(this.bmd,this.rect,new Point(x + ox,y + oy));
		}
	}
}