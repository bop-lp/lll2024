package asset.hamster
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol105")]
   public dynamic class HammerAsset extends MovieClip
   {
      public function HammerAsset()
      {
         super();
         addFrameScript(9,this.frame10);
      }
      
      internal function frame10() : *
      {
         stop();
      }
   }
}

