package
{
	import blitter.BlSprite;

	public class Player extends BlSprite
	{

		[Embed(source="/../media/guy.png")]
		protected var PlayerImage:Class;

		private var cave:Cave;

		public var mx:Number = 0;

		public var my:Number = 0;

		public function Player(cave:Cave)
		{
			super(new this.PlayerImage());
			this.cave = cave;
			this.hitmap = cave;
			this.x = 20;
			this.y = 20;
			this.dragX = 0.998;
			this.dragY = 0.998;
		}

		override public function enterFrame() : void
		{
			var current:int = this.cave.getTile(this.x + 8 >> 4,this.y + 8 >> 4);
			switch(current)
			{
				case 1:
					this.modifierX = -2;
					this.modifierY = 0;
					break;
				case 2:
					this.modifierX = 0;
					this.modifierY = -2;
					break;
				case 3:
					this.modifierX = 2;
					this.modifierY = 0;
					break;
				case 4:
					this.modifierX = 0;
					this.modifierY = 0;
					break;
				default:
					this.modifierX = 0;
					this.modifierY = 2;
			}
			this.modifierX += this.mx;
			this.modifierY += this.my;
		}
	}
}