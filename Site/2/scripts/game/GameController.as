package game
{
   import flash.events.EventDispatcher;
   import game.events.GameEvent;
   
   public class GameController extends EventDispatcher
   {
      public static const BOGU_LIMIT:int = 8;
      
      public static var POPUP_INDEX:Array = [0,1,2,3,4,5,6,7];
      
      private var _lastPopupIndex:int;
      
      private var _score:int;
      
      public function GameController()
      {
         super();
      }
      
      public function getPopupIndex() : int
      {
         var rand:int = int(Math.random() * POPUP_INDEX.length - 1);
         var popupIdx:int = int(POPUP_INDEX[rand]);
         POPUP_INDEX.splice(rand,1);
         POPUP_INDEX.push(popupIdx);
         return popupIdx;
      }
      
      public function startPlay() : void
      {
         _score = 0;
         dispatchEvent(new GameEvent("gamePlay"));
      }
      
      public function get score() : int
      {
         return _score;
      }
      
      public function attackAddScore() : void
      {
         _score++;
         dispatchEvent(new GameEvent("hitAddScore",_score));
         if(_score > 2 && _score % 8 == 1)
         {
            dispatchEvent(new GameEvent("quicken",_score % 10));
         }
      }
   }
}

