package asset.loading
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol62")]
   public dynamic class SmallLoadingAsset extends MovieClip
   {
      public var txtPercent:TextField;
      
      public var percentIcon:TextField;
      
      public var loading_mc:MovieClip;
      
      public function SmallLoadingAsset()
      {
         super();
      }
   }
}

