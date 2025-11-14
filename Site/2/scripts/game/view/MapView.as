package game.view
{
   import asset.hamster.hallAsset;
   import com.pickgliss.toplevel.StageReferance;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import game.CursorManager;
   import game.GameController;
   import game.events.GameEvent;
   import game.manager.PopupTimerManager;
   import game.objects.BooGoo;
   import game.objects.Hammer;
   
   public class MapView extends Sprite implements Disposeable
   {
      private static const BOGU_POS_ARRAY:Array = [{
         "x":115,
         "y":135
      },{
         "x":285,
         "y":125
      },{
         "x":460,
         "y":135
      },{
         "x":200,
         "y":190
      },{
         "x":370,
         "y":190
      },{
         "x":140,
         "y":290
      },{
         "x":285,
         "y":260
      },{
         "x":435,
         "y":290
      }];
      
      private var _mapAsset:MovieClip;
      
      private var _hammer:Hammer;
      
      private var _btnClose:SimpleButton;
      
      private var _boguContainer:Sprite;
      
      private var _bogus:Vector.<BooGoo>;
      
      private var _scoreField:TextField;
      
      private var _popupInterval:Number;
      
      private var _popupTimer:Timer;
      
      private var _isPaused:Boolean;
      
      private var _ctrller:GameController;
      
      private var _popupMgr:PopupTimerManager;
      
      public function MapView(ctrller:GameController)
      {
         super();
         _ctrller = ctrller;
         initView();
         addEvent();
      }
      
      private function initView() : void
      {
         var i:int = 0;
         var bogu:BooGoo = null;
         _mapAsset = new hallAsset();
         addChild(_mapAsset);
         _scoreField = _mapAsset["score_mc"]["scoreTxt"];
         _scoreField.text = "0";
         _btnClose = _mapAsset["close_btn"];
         addChild(_btnClose);
         _hammer = new Hammer();
         CursorManager.Instance.show(_hammer);
         _boguContainer = new Sprite();
         addChild(_boguContainer);
         _bogus = new Vector.<BooGoo>();
         for(i = 0; i < BOGU_POS_ARRAY.length; )
         {
            bogu = new BooGoo();
            bogu.x = BOGU_POS_ARRAY[i].x;
            bogu.y = BOGU_POS_ARRAY[i].y;
            _boguContainer.addChild(bogu);
            _bogus.push(bogu);
            i++;
         }
         _popupMgr = new PopupTimerManager(1500,700,160);
      }
      
      private function setPopupTimer(interval:Number) : void
      {
         if(_popupTimer)
         {
            _popupTimer.removeEventListener("timer",__onPopupTimer);
         }
         _popupTimer = new Timer(interval);
         _popupTimer.addEventListener("timer",__onPopupTimer);
         _popupTimer.start();
      }
      
      private function addEvent() : void
      {
         StageReferance.stage.addEventListener("mouseDown",__mouseDown);
         _ctrller.addEventListener("hitAddScore",__hitAddscore);
         _ctrller.addEventListener("quicken",__quicken);
         _btnClose.addEventListener("click",__btnCloseClick);
         _popupMgr.addEventListener("popupTimer",__onPopupTimer);
         _popupMgr.start();
      }
      
      private function removeEvent() : void
      {
         StageReferance.stage.removeEventListener("mouseDown",__mouseDown);
         _ctrller.removeEventListener("hitAddScore",__hitAddscore);
         _ctrller.removeEventListener("quicken",__quicken);
         _btnClose.removeEventListener("click",__btnCloseClick);
         _popupMgr.removeEventListener("popupTimer",__onPopupTimer);
      }
      
      private function __showComptele(evt:Event) : void
      {
         _popupMgr.resume();
      }
      
      private function __quicken(evt:GameEvent) : void
      {
         _popupMgr.quicken();
      }
      
      private function __hitAddscore(evt:GameEvent) : void
      {
         _scoreField.text = String(evt.paras[0]);
      }
      
      private function __onPopupTimer(evt:Event) : void
      {
         var popupIdx:int = _ctrller.getPopupIndex();
         _bogus[popupIdx].showUp();
      }
      
      private function __mouseDown(evt:MouseEvent) : void
      {
         _hammer.attack();
         attackHitTest();
      }
      
      private function __btnCloseClick(eve:MouseEvent) : void
      {
         dispatchEvent(new Event("close"));
      }
      
      private function attackHitTest() : void
      {
         var i:int = 0;
         var len:int = int(_bogus.length);
         for(i = 0; i < len; )
         {
            if(_bogus[i].isShowup && _bogus[i].hitTestPoint(_hammer.x,_hammer.y,true))
            {
               _bogus[i].whackDown();
               _ctrller.attackAddScore();
               break;
            }
            i++;
         }
      }
      
      public function dispose() : void
      {
         var child:DisplayObject = null;
         removeEvent();
         CursorManager.Instance.hide();
         if(_mapAsset)
         {
            ObjectUtils.disposeObject(_mapAsset);
         }
         _mapAsset = null;
         if(_scoreField)
         {
            ObjectUtils.disposeObject(_scoreField);
         }
         _scoreField = null;
         while(_boguContainer.numChildren > 0)
         {
            child = _boguContainer.getChildAt(0);
            child.removeEventListener("showComptele",__showComptele);
            ObjectUtils.disposeObject(child);
         }
         if(_boguContainer)
         {
            ObjectUtils.disposeObject(_boguContainer);
         }
         _boguContainer = null;
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

