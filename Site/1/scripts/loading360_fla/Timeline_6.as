package loading360_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol16")]
   public dynamic class Timeline_6 extends MovieClip
   {
      public var shine:MovieClip;
      
      public function Timeline_6()
      {
         super();
         addFrameScript(0,frame1,99,frame100);
      }
      
      internal function frame1() : *
      {
         this.shine.visible = true;
      }
      
      internal function frame100() : *
      {
         this.shine.visible = false;
      }
   }
}

