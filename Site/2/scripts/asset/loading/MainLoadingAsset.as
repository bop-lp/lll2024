package asset.loading
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol21")]
   public dynamic class MainLoadingAsset extends MovieClip
   {
      public var progressTxt:TextField;
      
      public var loaderinfoTxt:TextField;
      
      public var progressItem:MovieClip;
      
      public function MainLoadingAsset()
      {
         super();
      }
   }
}

