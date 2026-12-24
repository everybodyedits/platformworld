package blitter
{
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.display.Sprite;
	import flash.display.StageScaleMode;
	import flash.events.Event;

	public class BlGame extends Sprite
	{

		protected var screen:BitmapData;

		public var state:BlState;

		public function BlGame(width:int, height:int, scale:int)
		{
			super();
			stage.scaleMode = StageScaleMode.NO_SCALE;
			Bl.init(stage,width,height);
			stage.frameRate = 60;
			this.screen = new BitmapData(width,height,false,0);
			var sc:Bitmap = new Bitmap(this.screen);
			sc.width = width * scale;
			sc.height = height * scale;
			addChild(sc);
			addEventListener(Event.ENTER_FRAME,this.handleEnterFrame);
		}

		private function handleEnterFrame(e:Event) : void
		{
			if(this.state != null)
			{
				this.screen.lock();
				this.screen.fillRect(this.screen.rect,0);
				Bl.update();
				this.state.enterFrame();
				this.state.tick();
				this.state.draw(this.screen,0,0);
				Bl.exitFrame();
				this.state.exitFrame();
				this.screen.unlock();
			}
		}
	}
}