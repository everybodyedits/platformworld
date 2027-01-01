package
{
	import blitter.*;

	public class PlayState extends BlState
	{
		protected var player:Player;
		protected var cave:Cave;
		protected var map:MiniMap;
		private var queue:Array = [];

		public function PlayState()
		{
			super();
			this.cave = new Cave();
			var level:String = createWorld();
			this.cave.setMapString(level);
			add(this.cave);
			this.player = new Player(this.cave);
			add(this.player);
			target = this.player;
			cameraLag = 200;
			this.player.hitmap = this.cave;
			this.map = new MiniMap(level);
			add(this.map);
		}

		private function createWorld() : String
		{
			var rows:Array = [];
			var row:Array;

			for(var y:int = 0; y < mygame.worldHeight; y++)
			{
				row = [];
				for(var x:int = 0; x < mygame.worldWidth; x++)
				{
					row.push(x == 0 || x == mygame.worldWidth-1 || y == 0 || y == mygame.worldHeight-1 ? 5 : 0);
				}
				rows.push(row.join(","));
			}
			return rows.join("\n");
		}

		public function setFace(face:int) : void
		{
			this.player.frame = face;
		}

		public function setTile(xo:int, yo:int, value:int) : void
		{
			var old:int = this.cave.getTile(xo, yo);
			
			if(!mygame.tileRestrictions || (xo >= 1 && xo < mygame.worldWidth-1 && yo >= 5 && yo < mygame.worldHeight-1))
			{
				this.cave.setTile(xo,yo,value);
				if(this.cave.overlaps(this.player))
				{
					this.cave.setTile(xo,yo,old);
					this.queue.push(function():void
					{
						setTile(xo,yo,value);
					});
				}
				else
				{
					this.map.setTile(xo,yo,value);
				}
			}
		}

		override public function enterFrame() : void
		{
			var xo:int = 0;
			var yo:int = 0;
			var length:int = int(this.queue.length);
			while(Boolean(length--))
			{
				this.queue.shift()();
			}
			var nx:Number = 0;
			var ny:Number = 0;
			if(Boolean(this.player.modifierY))
			{
				if(Bl.isKeyJustPressed(32) && this.player.speedY == 0)
				{
					this.player.speedY -= this.player.modifierY * 280;
				}
				if(Bl.isKeyDown(37) || (mygame.modernControls && Bl.isKeyDown(65)))
				{
					nx = -1;
				}
				else if(Bl.isKeyDown(39) || (mygame.modernControls && Bl.isKeyDown(68)))
				{
					nx = 1;
				}
			}
			else if(Boolean(this.player.modifierX))
			{
				if(Bl.isKeyJustPressed(32) && this.player.speedX == 0)
				{
					this.player.speedX -= this.player.modifierX * 280;
				}
				if(Bl.isKeyDown(38) || (mygame.modernControls && Bl.isKeyDown(87)))
				{
					ny = -1;
				}
				else if(Bl.isKeyDown(40) || (mygame.modernControls && Bl.isKeyDown(83)))
				{
					ny = 1;
				}
			}
			else
			{
				if(Bl.isKeyDown(37) || (mygame.modernControls && Bl.isKeyDown(65)))
				{
					nx = -1;
				}
				else if(Bl.isKeyDown(39) || (mygame.modernControls && Bl.isKeyDown(68)))
				{
					nx = 1;
				}
				if(Bl.isKeyDown(38) || (mygame.modernControls && Bl.isKeyDown(87)))
				{
					ny = -1;
				}
				else if(Bl.isKeyDown(40) || (mygame.modernControls && Bl.isKeyDown(83)))
				{
					ny = 1;
				}
			}
			this.player.mx = nx;
			this.player.my = ny;
			if(Bl.isMouseJustPressed || (mygame.modernControls && Bl.isMouseDown))
			{
				xo = (Bl.mouseX - this.x) / 16 >> 0;
				yo = (Bl.mouseY - this.y) / 16 >> 0;
				this.setTile(xo,yo,Bl.data.brick);
			}
			if(mygame.minimap && mygame.modernControls && Bl.isKeyJustPressed(77))
			{
				Bl.data.showMap = !Bl.data.showMap;
			}
			remove(this.map);
			if(Boolean(Bl.data.showMap))
			{
				add(this.map);
			}
			this.map.showPlayer(this.player,4278255360);
			super.enterFrame();
		}
	}
}