package loading
{
   import asset.loading.MainLoadingAsset;
   import com.greensock.TweenLite;
   import com.greensock.easing.Sine;
   import com.pickgliss.toplevel.StageReferance;
   import com.pickgliss.ui.core.Disposeable;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.GameMainState;
   
   [Event(name="complete",type="flash.events.Event")]
   public class MainLoading extends Sprite implements Disposeable
   {
      private var _asset:Sprite;
      
      private var hammer:GameMainState;
      
      private var _blackShape:Shape;
      
      private var _progress:int;
      
      public function MainLoading()
      {
         super();
         _asset = new MainLoadingAsset();
         addChild(_asset);
         drawBlackShape();
         initHamster();
      }
      
      private function initHamster() : void
      {
         hammer = new GameMainState();
         hammer.x = 220;
         hammer.y = 75;
         hammer.scaleX = hammer.scaleY = 0.85;
         addChild(hammer);
      }
      
      private function drawBlackShape() : void
      {
         _blackShape = new Shape();
         _blackShape.graphics.beginFill(0,1);
         _blackShape.graphics.drawRect(0,0,StageReferance.stageWidth,StageReferance.stageHeight);
         _blackShape.graphics.endFill();
      }
      
      private function removeEvent() : void
      {
      }
      
      public function set progress(pg:int) : void
      {
         var p:int = 0;
         if(_progress == pg)
         {
            _asset["progressTxt"].text = frame + "%";
            if(frame >= getnextProgress())
            {
               _asset["progressItem"].stop();
            }
            return;
         }
         if(pg < 0)
         {
            pg = 0;
         }
         else if(p > 100)
         {
            pg == 100;
         }
         _progress = pg;
         var n:int = 1;
         p = 0;
         var name:String = "";
         if(_progress <= 40)
         {
            name = "程序文件";
            p = _progress / 40 * 100;
         }
         else if(_progress < 75)
         {
            name = "资源文件";
            p = _progress % 5 / 5 * 100;
            if(p > 0)
            {
               p += random();
            }
            n = (_progress - 40) / 5 + 2;
         }
         else if(_progress < 99)
         {
            name = "模板文件";
            p = _progress % 5 / 5 * 100;
            if(p > 0)
            {
               p += random();
            }
            n = (_progress - 75) / 5 + 9;
         }
         else
         {
            name = "模板文件";
            p = 100;
            n = 13;
         }
         _asset["loaderinfoTxt"].text = "正在加载[" + name + "]" + ":   " + (n > 9 ? "" : " ") + n + "/" + 13;
         _asset["progressTxt"].text = p + "%";
         _asset["progressItem"].gotoAndPlay(p);
         if(_progress >= 99)
         {
            _asset["progressItem"].gotoAndStop(100);
         }
      }
      
      private function random() : int
      {
         return Math.random() * 4 - 8;
      }
      
      private function getnextProgress() : int
      {
         var p:int = 0;
         if(_progress <= 40)
         {
            p = _progress / 40 * 100 + 2;
         }
         else if(_progress < 75)
         {
            p = _progress % 5 / 5 * 100 + 16;
            if(p > 0)
            {
               p += random();
            }
         }
         else if(_progress < 99)
         {
            p = _progress % 5 / 5 * 100 + 16;
            if(p > 0)
            {
               p += random();
            }
         }
         else
         {
            p = 100;
         }
         return p;
      }
      
      public function get progress() : int
      {
         return _progress;
      }
      
      public function set frame(value:int) : void
      {
         _asset["progressItem"].gotoAndStop(value);
      }
      
      public function get frame() : int
      {
         return _asset["progressItem"].currentFrame;
      }
      
      public function get clearCacheBtn() : Sprite
      {
         return _asset["clearCacheBtn"];
      }
      
      public function dispose() : void
      {
         TweenLite.killTweensOf(_blackShape);
         if(hammer && hammer.parent)
         {
            hammer.dispose();
         }
         hammer = null;
         _blackShape = null;
         if(parent)
         {
            parent.removeChild(this);
         }
         removeChild(_asset);
         removeEvent();
         _asset = null;
      }
      
      public function hide() : void
      {
         _blackShape.alpha = 0;
         addChild(_blackShape);
         TweenLite.to(_blackShape,1,{
            "alpha":1,
            "onComplete":onhideOver,
            "ease":Sine.easeIn
         });
      }
      
      public function show() : void
      {
         TweenLite.to(_blackShape,1,{
            "alpha":1,
            "onComplete":onShowOver,
            "ease":Sine.easeIn
         });
      }
      
      private function onhideOver() : void
      {
         dispatchEvent(new Event("complete"));
      }
      
      private function onShowOver() : void
      {
         dispose();
      }
   }
}

