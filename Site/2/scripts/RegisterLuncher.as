package
{
   import asset.loading.RegisterBgAsset;
   import com.pickgliss.loader.VersionUpdateManager;
   import com.pickgliss.ui.ComponentSetting;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.getDefinitionByName;
   
   public class RegisterLuncher extends Sprite
   {
      private static var RegisterPath:String = "1.png";
      
      private static const RegisterCodeModulePercent:int = 18;
      
      private static const RegisterCodeModulePercent1:int = 34;
      
      private static const RegisterUIModulePercent:int = 82;
      
      private static const TrainerPercent:int = 53;
      
      private static const EnterRegisterStateFunctionName:String = "register.RegisterState";
      
      private static const RegisterUIModule:String = "choicefigure";
      
      private static const ROAD_COMPONENT:String = "roadComponent";
      
      private var _registerBg:Sprite;
      
      private var _config:XML;
      
      private var _user:String;
      
      private var _pass:String;
      
      private var _configURL:String = "config.xml";
      
      private var _rid:String;
      
      private var _baiduEnterCode:String;
      
      private var _hasRegistered:Boolean;
      
      private var _nickname:String;
      
      private var _sex:Boolean;
      
      private var progress:MovieClip;
      
      private var UIModuleLoader:*;
      
      private var StageReferance:*;
      
      private var LoaderManager:*;
      
      private var ClassUtils:*;
      
      private var LayerManager:*;
      
      private var LoaderSavingManager:*;
      
      private var _dataLoader:URLLoader;
      
      private var _oldFlashSite:String;
      
      private var _backUrl:String;
      
      private var _md5Dic:Object = null;
      
      private var _isSecondLoad:Boolean = false;
      
      public function RegisterLuncher()
      {
         super();
      }
      
      public function lunch(config:XML, user:String, pass:String, rid:String, $baiduEnterCode:String, hasRegistered:Boolean, nickname:String = "", sex:Boolean = true, md5Dic:Object = null) : void
      {
         _config = config;
         _hasRegistered = hasRegistered;
         _nickname = nickname;
         _sex = sex;
         _md5Dic = md5Dic;
         _oldFlashSite = _config..config[0].FLASHSITE.@value;
         _backUrl = _config..config[0].BACKUP_FLASHSITE.@value;
         RegisterPath = _oldFlashSite + RegisterPath + "?" + Math.random();
         RegisterPath = VersionUpdateManager.getLoadFilePath(RegisterPath);
         _user = user;
         _pass = pass;
         _rid = rid;
         _baiduEnterCode = $baiduEnterCode;
         _registerBg = new RegisterBgAsset() as Sprite;
         addChild(_registerBg);
         SmallLoading.Instance.show(false,true);
         SmallLoading.Instance.progress = 0;
         _dataLoader = new URLLoader();
         _dataLoader.dataFormat = "binary";
         _dataLoader.addEventListener("complete",__registerDataComplete);
         _dataLoader.addEventListener("progress",__onRegisterProgress);
         _dataLoader.addEventListener("ioError",__loaderError);
         _dataLoader.addEventListener("securityError",__loaderError);
         _dataLoader.load(new URLRequest(RegisterPath));
      }
      
      private function __loaderError(event:Event) : void
      {
         trace(event);
      }
      
      private function dataLoaderRemoveEvent() : void
      {
         _dataLoader.removeEventListener("complete",__registerDataComplete);
         _dataLoader.removeEventListener("progress",__onRegisterProgress);
         _dataLoader.removeEventListener("ioError",__loaderError);
         _dataLoader.removeEventListener("securityError",__loaderError);
      }
      
      private function __registerDataComplete(event:Event) : void
      {
         var bytes:ByteArray = ByteArray(_dataLoader.data);
         analyMd5(bytes);
      }
      
      public function analyMd5(content:ByteArray) : void
      {
         var temp:ByteArray = null;
         if(ComponentSetting.USEMD5 && (_md5Dic["1.png"] || hasHead(content)))
         {
            if(compareMD5(content))
            {
               temp = new ByteArray();
               content.position = 37;
               content.readBytes(temp);
               regsisterLoad(temp);
            }
            else
            {
               if(_isSecondLoad)
               {
                  if(ExternalInterface.available)
                  {
                     ExternalInterface.call("alert",RegisterPath + ":is old");
                  }
               }
               else
               {
                  RegisterPath = RegisterPath.replace(_oldFlashSite,_backUrl);
                  _dataLoader.load(new URLRequest(RegisterPath));
               }
               _isSecondLoad = true;
            }
         }
         else
         {
            regsisterLoad(content);
         }
      }
      
      private function compareMD5(temp:ByteArray) : Boolean
      {
         var source:int = 0;
         var target:int = 0;
         var md5Bytes:ByteArray = new ByteArray();
         md5Bytes.writeUTFBytes(_md5Dic["1.png"]);
         md5Bytes.position = 0;
         temp.position = 5;
         while(md5Bytes.bytesAvailable > 0)
         {
            source = md5Bytes.readByte();
            target = temp.readByte();
            if(source != target)
            {
               return false;
            }
         }
         return true;
      }
      
      private function hasHead(temp:ByteArray) : Boolean
      {
         var source:int = 0;
         var target:int = 0;
         var road7Byte:ByteArray = new ByteArray();
         road7Byte.writeUTFBytes(ComponentSetting.swf_head);
         road7Byte.position = 0;
         temp.position = 0;
         while(road7Byte.bytesAvailable > 0)
         {
            source = road7Byte.readByte();
            target = temp.readByte();
            if(source != target)
            {
               return false;
            }
         }
         return true;
      }
      
      private function regsisterLoad(content:ByteArray) : void
      {
         dataLoaderRemoveEvent();
         var regsisterLoader:Loader = new Loader();
         regsisterLoader.contentLoaderInfo.addEventListener("complete",__onLoadRegisterComplete);
         regsisterLoader.loadBytes(content,new LoaderContext(false,ApplicationDomain.currentDomain));
      }
      
      private function __onRegisterProgress(event:ProgressEvent) : void
      {
         SmallLoading.Instance.progress = event.bytesLoaded / event.bytesTotal * registerCodePercent;
      }
      
      private function __onLoadRegisterComplete(event:Event) : void
      {
         initComponent();
         event.target.removeEventListener("complete",__onLoadRegisterComplete);
         event.target.removeEventListener("progress",__onRegisterProgress);
         StageReferance.setup(stage);
         var loaderContext:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         LoaderManager.Instance.setup(loaderContext,String(Math.random()));
         var temp:XMLList = _config..update;
         for each(var node in temp)
         {
            LoaderSavingManager.parseUpdate(node);
         }
         ClassUtils.uiSourceDomain = loaderContext.applicationDomain;
         ComponentSetting.LANGUAGE = _config..config[0].LANGUAGE.@value;
         ComponentSetting.md5Dic = _md5Dic;
         LayerManager.Instance.setup(StageReferance.stage);
         UIModuleLoader.Instance.setup(_config..config[0].FLASHSITE.@value,_config..config[0].BACKUP_FLASHSITE.@value);
         SmallLoading.Instance.setup(LayerManager.Instance.getLayerByType(LayerManager.STAGE_DYANMIC_LAYER));
         UIModuleLoader.Instance.addEventListener("uiMoudleProgress",__onUIModuleProgress);
         UIModuleLoader.Instance.addEventListener("uiModuleComplete",__onUIModuleComplete);
         UIModuleLoader.Instance.addUIModuleImp("choicefigure");
      }
      
      private function initComponent() : void
      {
         UIModuleLoader = getDefinitionByName("com.pickgliss.loader.UIModuleLoader");
         StageReferance = getDefinitionByName("com.pickgliss.toplevel.StageReferance");
         LoaderManager = getDefinitionByName("com.pickgliss.loader.LoaderManager");
         ClassUtils = getDefinitionByName("com.pickgliss.utils.ClassUtils");
         LayerManager = getDefinitionByName("com.pickgliss.ui.LayerManager");
         LoaderSavingManager = getDefinitionByName("com.pickgliss.loader.LoaderSavingManager");
      }
      
      private function __onUIModuleComplete(event:Event) : void
      {
         UIModuleLoader.Instance.removeEventListener("uiMoudleProgress",__onUIModuleProgress);
         UIModuleLoader.Instance.removeEventListener("uiModuleComplete",__onUIModuleComplete);
         UIModuleLoader.Instance.addEventListener("uiModuleComplete",__onUIModuleComplete1);
         UIModuleLoader.Instance.addUIModuleImp("roadComponent");
      }
      
      private function __onUIModuleComplete1(event:Event) : void
      {
         UIModuleLoader.Instance.removeEventListener("uiModuleComplete",__onUIModuleComplete1);
         if(!_hasRegistered)
         {
            SmallLoading.Instance.hide();
         }
         var RegisterState:* = getDefinitionByName("register.RegisterState");
         RegisterState.EnterRegisterState(_config..config[0],_user,_pass,_rid,_baiduEnterCode,_hasRegistered,_nickname,_sex);
         getDefinitionByName("Loading").sendTo360Agent(_config..config[0],_user,2);
      }
      
      private function __onUIModuleProgress(event:Event) : void
      {
         SmallLoading.Instance.progress = Math.round(event["loader"].progress * registerUIPercent) + registerCodePercent;
      }
      
      private function get registerCodePercent() : int
      {
         if(_hasRegistered)
         {
            return 33;
         }
         return 49;
      }
      
      private function get registerUIPercent() : int
      {
         if(_hasRegistered)
         {
            return 33;
         }
         return 51;
      }
   }
}

