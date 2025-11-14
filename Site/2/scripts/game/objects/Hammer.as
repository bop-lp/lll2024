package game.objects
{
   import asset.hamster.HammerAsset;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class Hammer extends Sprite implements Disposeable
   {
      private var _asset:MovieClip;
      
      public function Hammer()
      {
         super();
         initView();
      }
      
      private function initView() : void
      {
         _asset = MovieClip(new HammerAsset().getChildAt(0));
         _asset.stop();
         addChild(_asset);
         x = mouseX;
         y = mouseY;
      }
      
      public function attack() : void
      {
         if(_asset)
         {
            _asset.gotoAndPlay("attack");
         }
      }
      
      public function dispose() : void
      {
         if(_asset)
         {
            ObjectUtils.disposeObject(_asset);
         }
         _asset = null;
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

