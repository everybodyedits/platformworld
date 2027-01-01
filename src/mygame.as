package
{
	import blitter.*;
	import flash.display.Bitmap;
	import flash.display.Sprite;
	import flash.events.MouseEvent;
	import flash.text.TextField;
	import flash.text.TextFormat;

	[SWF(width="640",height="496",backgroundColor="#222222",frameRate="24")]
	[SWF(width="640",height="496",backgroundColor="#222222")]
	public class mygame extends BlGame
	{
		[Embed(source="/../media/rocks.png")]
		public static var Rocks:Class;
		[Embed(source="/../media/guy.png")]
		public static var Guy:Class;
		[Embed(source="/../media/selector.png")]
		public static var Selector:Class;

		// Constants that allow deviation from the game's usual restrictions. You know, for fun
		public static const worldWidth:int = 200;
		public static const worldHeight:int = 200;
		public static const tileRestrictions:Boolean = true;

		public static const modernControls:Boolean = false;
		public static const smileys:Boolean = true;
		public static const minimap:Boolean = true;

		public function mygame()
		{
			super(640,480,1);
			state = new PlayState();
			Bl.data.showMap = false;
			createBottomBar();
		}

		private function createBottomBar() : void
		{
			var selectorbg:Bitmap;
			var guybg:Bitmap;
			var t:TextField;
			var t2:TextField;
			var t3:TextField;
			var tf:TextFormat;
			var content:Sprite = null;
			var gcontent:Sprite = null;
			var selector:Bitmap = null;
			var youselector:Bitmap = null;
			selectorbg = new Rocks();
			content = new Sprite();
			content.addChild(selectorbg);
			stage.addChild(content);
			content.y = 480;
			guybg = new Guy();
			gcontent = new Sprite();
			gcontent.addChild(guybg);
			if(smileys)
			{
				stage.addChild(gcontent);
			}
			gcontent.y = 480;
			t = new TextField();
			t2 = new TextField();
			t3 = new TextField();
			tf = new TextFormat();
			tf.color = 16777215;
			tf.bold = true;
			tf.font = "Arial";
			t.defaultTextFormat = tf;
			t2.defaultTextFormat = tf;
			t3.defaultTextFormat = tf;
			t.text = "Types:";
			t.selectable = false;
			t.width = t.textWidth + 10;
			t3.text = "You:";
			t3.selectable = false;
			t3.width = t3.textWidth + 10;
			t3.y = 480;
			if(smileys)
			{
				stage.addChild(t3);
			}
			t2.addEventListener(MouseEvent.CLICK,function(e:MouseEvent):void
			{
				e.preventDefault();
				e.stopImmediatePropagation();
				Bl.data.showMap = !Bl.data.showMap;
			});
			t2.text = "Toggle map";
			t2.selectable = false;
			t2.width = t2.textWidth + 10;
			t2.y = 480;
			t2.x = 640 - t2.width + 5;
			if(minimap)
			{
				stage.addChild(t2);
			}
			content.x = t.width;
			stage.addChild(t);
			t.y = 480;
			t3.x = content.width + content.x + 10;
			gcontent.x = t3.x + t3.width;
			selector = new Selector();
			selector.y = 480;
			selector.x = content.x;
			stage.addChild(selector);
			youselector = new Selector();
			youselector.y = 480;
			youselector.x = gcontent.x;
			if(smileys)
			{
				stage.addChild(youselector);
			}
			Bl.data.brick = 0;
			content.addEventListener(MouseEvent.MOUSE_DOWN,function(e:MouseEvent):void
			{
				e.preventDefault();
				e.stopImmediatePropagation();
				Bl.data.brick = Math.min(content.mouseX >> 4,20);
				selector.x = (Math.min(content.mouseX >> 4,20) << 4) + content.x;
			});
			gcontent.addEventListener(MouseEvent.MOUSE_DOWN,function(e:MouseEvent):void
			{
				e.preventDefault();
				e.stopImmediatePropagation();
				(state as PlayState).setFace(Math.min(gcontent.mouseX >> 4,5));
				youselector.x = (Math.min(gcontent.mouseX >> 4,5) << 4) + gcontent.x;
			});
		}
	}
}