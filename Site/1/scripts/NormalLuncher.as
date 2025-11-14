package
{
   import com.pickgliss.loader.LoaderEvent;
   import com.pickgliss.loader.LoaderManager;
   import com.pickgliss.loader.LoaderSavingManager;
   import com.pickgliss.loader.ModuleLoader;
   import com.pickgliss.toplevel.StageReferance;
   import com.pickgliss.ui.LayerManager;
   import com.pickgliss.utils.ClassUtils;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.external.ExternalInterface;
   import flash.utils.getDefinitionByName;
   import loading.MainLoading;
   
   public class NormalLuncher
   {
      private static const DDT_CLASS_PATH:String = "ddt.DDT";
      
      private static const StartupLoaderClass:String = "ddt.loader.StartupResourceLoader";
      
      private static const START_PROGRESS_VALUE:Number = 20;
      
      private static const CORE_PROGRESS_VALUE:Number = 20;
      
      private var CorePath:String = "2.png";
      
      private var _config:XML;
      
      private var _user:String;
      
      private var _pass:String;
      
      private var _rid:String;
      
      private var _baiduEnterCode:String;
      
      private var _minGrade:int;
      
      private var _startupLoader:*;
      
      private var smallLoading:*;
      
      private var _coreLoader:ModuleLoader;
      
      private var _loginType:String = "default";
      
      private var _mainLoading:MainLoading;
      
      public function NormalLuncher()
      {
         super();
      }
      
      public function lunch(config:XML, user:String, pass:String, rid:String, $baiduEnterCode:String, loginType:String = "defalut") : void
      {
         _config = config;
         CorePath = config.FLASHSITE.@value + "2.png";
         _user = user;
         _pass = pass;
         _rid = rid;
         _loginType = loginType;
         _baiduEnterCode = $baiduEnterCode;
         smallLoading = getDefinitionByName("SmallLoading");
         smallLoading.Instance.setup(LayerManager.Instance.getLayerByType(1));
         loadCore();
      }
      
      private function loadCore() : void
      {
         _mainLoading = new MainLoading();
         LayerManager.Instance.addToLayer(_mainLoading,1);
         _coreLoader = LoaderManager.Instance.creatLoader(CorePath,4);
         _coreLoader.addEventListener("complete",__onloadCoreComplete);
         LoaderManager.Instance.startLoad(_coreLoader);
         StageReferance.stage.addEventListener("enterFrame",__onLoadingProgress);
         getDefinitionByName("Loading").sendTo360Agent(_config,_user,2);
      }
      
      private function __onClearCacheClicked(e:MouseEvent) : void
      {
         reset();
         _mainLoading.clearCacheBtn.removeEventListener("click",__onClearCacheClicked);
      }
      
      public function reset() : void
      {
         try
         {
            LoaderSavingManager.clearAllCache();
         }
         catch(e:Error)
         {
         }
         var _site:String = "";
         if(StageReferance.stage.loaderInfo.parameters["site"])
         {
            _site = StageReferance.stage.loaderInfo.parameters["site"];
         }
         var url:String = String(_config.LOGIN_PATH.@value).replace("{user}",_user);
         url = url.replace("{site}",_site);
         try
         {
            ExternalInterface.call("toLocation",url,"已清除游戏缓存。");
         }
         catch(e:Error)
         {
            trace(e.message);
         }
      }
      
      private function __onLoadingProgress(event:Event) : void
      {
         if(_coreLoader.isLoading)
         {
            _mainLoading.progress = 20 + 20 * _coreLoader.progress;
         }
         else if(_coreLoader.isComplete)
         {
            _mainLoading.progress = _startupLoader.Instance.progress;
         }
      }
      
      private function __onLoadingHideComplete(event:Event) : void
      {
         _mainLoading.removeEventListener("complete",__onLoadingHideComplete);
         _mainLoading.show();
      }
      
      private function __onloadCoreComplete(event:LoaderEvent) : void
      {
         event.loader.removeEventListener("complete",__onloadCoreComplete);
         var ddtInstance:* = ClassUtils.CreatInstance("ddt.DDT");
         _startupLoader = getDefinitionByName("ddt.loader.StartupResourceLoader");
         _startupLoader.Instance.addEventListener("complete",__onStartupComplete);
         ddtInstance.lunch(_config,_user,_pass,2,_rid,_baiduEnterCode,_loginType);
      }
      
      private function __onStartupComplete(event:Event) : void
      {
         _startupLoader.Instance.removeEventListener("complete",__onStartupComplete);
         StageReferance.stage.removeEventListener("enterFrame",__onLoadingProgress);
         _mainLoading.addEventListener("complete",__onLoadingHideComplete);
         _mainLoading.hide();
      }
   }
}

