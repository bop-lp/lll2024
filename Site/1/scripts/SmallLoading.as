package
{
   import asset.loading.CloseButton;
   import asset.loading.SmallLoadingAsset;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   [Event(name="complete",type="flash.events.Event")]
   public class SmallLoading extends Sprite
   {
      private static var _instance:SmallLoading;
      
      private var _asset:MovieClip = new SmallLoadingAsset() as MovieClip;
      
      private var _closeBtn:SimpleButton;
      
      private var _showLayer:Sprite;
      
      private var _autoRemoveChild:Boolean;
      
      private var _progress:int;
      
      public function SmallLoading()
      {
         addChild(_asset);
         _closeBtn = new CloseButton() as SimpleButton;
         _closeBtn.x = 254;
         _closeBtn.y = -35;
         _asset.addChild(_closeBtn);
         _closeBtn.addEventListener("click",__onCloseClick);
         super();
      }
      
      public static function get Instance() : SmallLoading
      {
         if(_instance == null)
         {
            _instance = new SmallLoading();
         }
         return _instance;
      }
      
      private function __onCloseClick(event:MouseEvent) : void
      {
         dispatchEvent(new Event("close"));
      }
      
      public function show(blackGound:Boolean = true, autoRemoveChild:Boolean = true) : void
      {
         _autoRemoveChild = autoRemoveChild;
         x = 440;
         y = 260;
         _showLayer.addChild(this);
         if(blackGound)
         {
            graphics.beginFill(0,0.4);
            graphics.drawRect(-2000,-2000,4000,4000);
            graphics.endFill();
         }
         _asset["txtPercent"].visible = true;
         _asset["percentIcon"].visible = true;
         _asset.addFrameScript(23,stopMovie);
         _asset.gotoAndStop("center");
      }
      
      private function stopMovie() : void
      {
         _asset.stop();
      }
      
      public function get isShow() : Boolean
      {
         if(parent)
         {
            return true;
         }
         return false;
      }
      
      public function hide() : void
      {
         graphics.clear();
         if(parent)
         {
            parent.removeChild(this);
         }
      }
      
      public function set progress(p:int) : void
      {
         _progress = p;
         _asset["txtPercent"].autoSize = "right";
         _asset["txtPercent"].text = _progress.toString();
         if(_progress >= 100)
         {
            dispatchEvent(new Event("complete"));
            _asset.gotoAndPlay("center");
            _asset["txtPercent"].visible = false;
            _asset["percentIcon"].visible = false;
            if(_autoRemoveChild)
            {
               hide();
            }
         }
      }
      
      public function get progress() : int
      {
         return _progress;
      }
      
      public function setup(layer:Sprite) : void
      {
         _showLayer = layer;
      }
   }
}

