package game.objects
{
   import asset.hamster.BoguAsset;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class BooGoo extends Sprite implements Disposeable
   {
      public static const SHOW_COMPTELE:String = "showComptele";
      
      private static const SHOWUP_LABEL:String = "showUp";
      
      private static const WHACKDOWN_LABEL:String = "whackDown";
      
      private var _assetBugo:MovieClip;
      
      private var _stateLabel:String;
      
      public function BooGoo()
      {
         super();
         initView();
      }
      
      private function initView() : void
      {
         _assetBugo = new BoguAsset();
         _assetBugo.stop();
         addChild(_assetBugo);
         _assetBugo.addEventListener("showComptele",__showComptele);
      }
      
      public function get isShowup() : Boolean
      {
         return "showUp" == _assetBugo.currentLabel;
      }
      
      public function whackDown() : void
      {
         _assetBugo.gotoAndPlay("whackDown");
      }
      
      public function showUp() : void
      {
         _assetBugo.gotoAndPlay("showUp");
      }
      
      private function __showComptele(evt:Event) : void
      {
         dispatchEvent(new Event("showComptele"));
      }
      
      public function dispose() : void
      {
         _assetBugo.removeEventListener("showComptele",__showComptele);
         if(_assetBugo)
         {
            ObjectUtils.disposeObject(_assetBugo);
         }
         _assetBugo = null;
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

