package asset.hamster
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol95")]
   public dynamic class BoguAsset extends MovieClip
   {
      public function BoguAsset()
      {
         super();
         addFrameScript(0,this.frame1,44,this.frame45,65,this.frame66);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame45() : *
      {
         stop();
         dispatchEvent(new Event("showComptele"));
      }
      
      internal function frame66() : *
      {
         gotoAndStop("showComptele");
      }
   }
}

