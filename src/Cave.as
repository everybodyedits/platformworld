package
{
	import blitter.BlTilemap;

	public class Cave extends BlTilemap
	{
		[Embed(source="/../media/rocks.png")]
		protected var Rocks:Class;

		public function Cave()
		{
			super(new this.Rocks(),5);
		}
	}
}