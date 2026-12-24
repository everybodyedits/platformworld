package blitter
{
	import flash.display.BitmapData;
	
	public class BlObject
	{
		protected var _x:Number = 0;

		protected var _y:Number = 0;

		protected var _speedX:Number = 0;

		protected var _speedY:Number = 0;

		protected var _modifierX:Number = 0;

		protected var _modifierY:Number = 0;

		protected var _dragX:Number = 0;

		protected var _dragY:Number = 0;

		public var width:int = 1;

		public var height:int = 1;

		public var moving:Boolean = false;

		public var hitmap:BlTilemap;

		public var last:Number;

		public function BlObject()
		{
			super();
		}

		public function update() : void
		{
			var ox:Number = NaN;
			var oy:Number = NaN;
			if(Boolean(this._speedX) || Boolean(this._modifierX))
			{
				this._speedX += this._modifierX;
				this._speedX *= this._dragX;
				if(this.hitmap != null)
				{
					ox = this._x;
					this._x += this._speedX;
					if(this.hitmap.overlaps(this))
					{
						this._x = Math.round(ox);
						this._speedX = 0;
					}
				}
				else
				{
					this._x += this._speedX;
				}
			}
			if(Boolean(this._speedY) || Boolean(this._modifierY))
			{
				this._speedY += this._modifierY;
				this._speedY *= this._dragY;
				if(this.hitmap != null)
				{
					oy = this._y;
					this._y += this._speedY;
					if(this.hitmap.overlaps(this))
					{
						this._y = Math.round(oy);
						this._speedY = 0;
					}
				}
				else
				{
					this._y += this._speedY;
				}
			}
			this.moving = Boolean(this._speedX * 512 >> 0) || Boolean(this._speedY * 512 >> 0) ? true : false;
		}

		public function draw(target:BitmapData, ox:Number, oy:Number) : void
		{
			target.setPixel(this._x + ox >> 0,this._y + oy >> 0,16777215);
		}

		public function enterFrame() : void
		{
		}

		public function tick() : void
		{
			for(var a:int = 0; a < Bl.elapsed; a++)
			{
				this.update();
			}
		}

		public function exitFrame() : void
		{
		}

		public function get speedX() : Number
		{
			return this._speedX * 1000;
		}

		public function set speedX(value:Number) : void
		{
			this._speedX = value / 1000;
		}

		public function get speedY() : Number
		{
			return this._speedY * 1000;
		}

		public function set speedY(value:Number) : void
		{
			this._speedY = value / 1000;
		}

		public function get modifierX() : Number
		{
			return this._modifierX * 1000;
		}

		public function set modifierX(value:Number) : void
		{
			this._modifierX = value / 1000;
		}

		public function get modifierY() : Number
		{
			return this._modifierY * 1000;
		}

		public function set modifierY(value:Number) : void
		{
			this._modifierY = value / 1000;
		}

		public function get dragX() : Number
		{
			return this._dragX;
		}

		public function set dragX(value:Number) : void
		{
			this._dragX = value;
		}

		public function get dragY() : Number
		{
			return this._dragY;
		}

		public function set dragY(value:Number) : void
		{
			this._dragY = value;
		}

		public function set x(nx:Number) : void
		{
			this._x = nx;
		}

		public function get x() : Number
		{
			return this._x;
		}

		public function set y(ny:Number) : void
		{
			this._y = ny;
		}

		public function get y() : Number
		{
			return this._y;
		}
	}
}