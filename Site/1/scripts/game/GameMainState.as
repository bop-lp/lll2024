package game
{
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.view.MapView;
   
   public class GameMainState extends Sprite implements Disposeable
   {
      private var _map:MapView;
      
      private var _gameCtrl:GameController;
      
      public function GameMainState()
      {
         super();
         initView();
      }
      
      private function initView() : void
      {
         _gameCtrl = new GameController();
         _map = new MapView(_gameCtrl);
         addChildAt(_map,0);
         _map.addEventListener("close",__close);
      }
      
      private function __close(evt:Event) : void
      {
         dispose();
      }
      
      public function dispose() : void
      {
         if(_map)
         {
            ObjectUtils.disposeObject(_map);
         }
         _map = null;
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

