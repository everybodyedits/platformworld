package blitter
{
	import flash.display.BitmapData;

	public class BlContainer extends BlObject
	{
		protected var content:Array = [];

		public var target:BlObject;

		public var cameraLag:uint = 0;

		public function BlContainer()
		{
			super();
		}

		public function add(o:BlObject) : BlObject
		{
			this.content.push(o);
			return o;
		}

		public function remove(o:BlObject) : BlObject
		{
			for(var a:int = 0; a < this.content.length; a++)
			{
				if(this.content[a] === o)
				{
					this.content.splice(a,1);
					break;
				}
			}
			return o;
		}

		override public function update() : void
		{
			if(this.target != null)
			{
				this.x -= (this.x - ((-this.target.x >> 0) + Bl.width / 2)) / (this.cameraLag + 1);
				this.y -= (this.y - ((-this.target.y >> 0) + Bl.height / 2)) / (this.cameraLag + 1);
			}
		}

		override public function tick() : void
		{
			var o:BlObject = null;
			for each(o in this.content)
			{
				o.tick();
			}
			super.tick();
		}

		override public function exitFrame() : void
		{
			var o:BlObject = null;
			for each(o in this.content)
			{
				o.exitFrame();
			}
		}

		override public function enterFrame() : void
		{
			var o:BlObject = null;
			for each(o in this.content)
			{
				o.enterFrame();
			}
		}

		override public function draw(target:BitmapData, ox:Number, oy:Number) : void
		{
			var o:BlObject = null;
			for each(o in this.content)
			{
				o.draw(target,ox + _x,oy + _y);
			}
		}
	}
}