package game
{
   import com.pickgliss.toplevel.StageReferance;
   import com.pickgliss.utils.ObjectUtils;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.ui.Mouse;
   
   public class CursorManager
   {
      private static var _instance:CursorManager;
      
      private var _currentCursor:DisplayObject;
      
      public function CursorManager()
      {
         super();
      }
      
      public static function get Instance() : CursorManager
      {
         if(_instance == null)
         {
            _instance = new CursorManager();
         }
         return _instance;
      }
      
      public function show(cursor:DisplayObject) : void
      {
         if(cursor == _currentCursor)
         {
            return;
         }
         if(_currentCursor)
         {
            ObjectUtils.disposeObject(_currentCursor);
         }
         _currentCursor = cursor;
         Sprite(_currentCursor).mouseEnabled = false;
         Sprite(_currentCursor).mouseChildren = false;
         Mouse.hide();
         StageReferance.stage.addChild(_currentCursor);
         StageReferance.stage.addEventListener("mouseMove",__onMouseMove);
      }
      
      public function hide() : void
      {
         StageReferance.stage.removeEventListener("mouseMove",__onMouseMove);
         if(_currentCursor)
         {
            ObjectUtils.disposeObject(_currentCursor);
         }
         _currentCursor = null;
         Mouse.show();
      }
      
      private function __onMouseMove(evt:MouseEvent) : void
      {
         _currentCursor.x = StageReferance.stage.mouseX;
         _currentCursor.y = StageReferance.stage.mouseY;
      }
   }
}

