package game.manager
{
   import com.pickgliss.toplevel.StageReferance;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.getTimer;
   
   public class PopupTimerManager extends EventDispatcher
   {
      public static const POPUP_COMPTELE:String = "popupComptele";
      
      public static const POPUP_TIMER:String = "popupTimer";
      
      private var _minBetween:Number;
      
      private var _timeBetween:Number;
      
      private var _nextPopup:Number;
      
      private var _paused:Boolean;
      
      private var _speed:Number;
      
      public function PopupTimerManager(maxBetween:Number, minBetween:Number, speed:Number)
      {
         super();
         _timeBetween = maxBetween;
         _minBetween = minBetween;
         _speed = speed;
      }
      
      public function start() : void
      {
         _nextPopup = getTimer() + _timeBetween;
         _paused = false;
         StageReferance.stage.addEventListener("enterFrame",__enterFrame);
      }
      
      public function pause() : void
      {
         _paused = true;
      }
      
      public function resume() : void
      {
         _paused = false;
      }
      
      public function quicken(speed:Number = NaN) : void
      {
         if(isNaN(speed))
         {
            _timeBetween -= _speed;
         }
         else
         {
            _timeBetween -= speed;
         }
         if(_timeBetween < _minBetween)
         {
            _timeBetween = _minBetween;
         }
      }
      
      private function __enterFrame(evt:Event) : void
      {
         if(!_paused)
         {
            if(getTimer() >= _nextPopup)
            {
               dispatchEvent(new Event("popupTimer"));
               _nextPopup = getTimer() + _timeBetween;
            }
         }
      }
      
      public function dispose() : void
      {
         StageReferance.stage.removeEventListener("enterFrame",__enterFrame);
      }
   }
}

