package blitter
{
	import flash.display.Stage;
	import flash.events.KeyboardEvent;
	import flash.events.MouseEvent;

	public class Bl
	{
		private static var stage:Stage;

		public static var width:Number;

		public static var height:Number;

		private static var last:Number = 0;

		private static var offset:Number = 0;

		private static var keys:Object = {};

		private static var justPressedKeys:Object = {};

		private static var mouseDown:Boolean = false;

		private static var mouseJustPressed:Boolean = false;

		public static var data:Object = {};

		public function Bl()
		{
			super();
		}

		public static function init(s:Stage, w:Number, h:Number) : void
		{
			width = w;
			height = h;
			stage = s;
			stage.addEventListener(KeyboardEvent.KEY_DOWN,handleKeyDown);
			stage.addEventListener(KeyboardEvent.KEY_UP,handleKeyUp);
			stage.addEventListener(MouseEvent.MOUSE_DOWN,handleMouseDown);
			stage.addEventListener(MouseEvent.MOUSE_UP,handleMouseUp);
			last = new Date().getTime();
		}

		public static function update() : void
		{
			var now:Number = new Date().getTime();
			offset = now - last;
			last = now;
		}

		public static function get elapsed() : Number
		{
			return offset < 200 ? offset : 200;
		}

		public static function get mouseX() : Number
		{
			return stage.mouseX;
		}

		public static function get mouseY() : Number
		{
			return stage.mouseY;
		}

		public static function get isMouseDown() : Boolean
		{
			return mouseDown;
		}

		public static function get isMouseJustPressed() : Boolean
		{
			return mouseJustPressed;
		}

		public static function isKeyDown(k:int) : Boolean
		{
			return Boolean(keys[k]) ? true : false;
		}

		public static function isKeyJustPressed(k:int) : Boolean
		{
			return Boolean(justPressedKeys[k]) ? true : false;
		}

		public static function exitFrame() : void
		{
			justPressedKeys = {};
			mouseJustPressed = false;
		}

		protected static function handleMouseDown(e:MouseEvent) : void
		{
			mouseDown = true;
			mouseJustPressed = true;
		}

		protected static function handleMouseUp(e:MouseEvent) : void
		{
			mouseDown = false;
		}

		protected static function handleKeyDown(e:KeyboardEvent) : void
		{
			trace(e.keyCode);
			keys[e.keyCode] = true;
			justPressedKeys[e.keyCode] = true;
		}

		protected static function handleKeyUp(e:KeyboardEvent) : void
		{
			delete keys[e.keyCode];
		}
	}
}