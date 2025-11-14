package
{
   import com.pickgliss.loader.LoaderEvent;
   import com.pickgliss.loader.LoaderManager;
   import com.pickgliss.loader.LoaderSavingManager;
   import com.pickgliss.loader.TextLoader;
   import com.pickgliss.loader.UIModuleLoader;
   import com.pickgliss.toplevel.StageReferance;
   import com.pickgliss.ui.ComponentSetting;
   import com.pickgliss.ui.LayerManager;
   import com.pickgliss.utils.ClassUtils;
   import com.pickgliss.utils.MD5;
   import flash.display.Sprite;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   
   [SWF(width="1000",height="600",frameRate="25",backgroundColor="#000000")]
   public class DDT_Loading extends Sprite
   {
      public static var time:Number;
      
      private var _configLoader:TextLoader;
      
      private var _config:XML;
      
      private var _luncher:NormalLuncher;
      
      private var _requestPath:String;
      
      private var _user:String = "sindy01";
      
      private var _pass:String = "111111";
      
      private var _configURL:String = "config360.xml";
      
      private var _minGrade:int;
      
      private var _rid:String = "";
      
      private var _baiduEnterCode:String = "";
      
      public function DDT_Loading()
      {
         super();
         _configURL = "config.xml";
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener("addedToStage",init);
         }
      }
      
      private function init(event:Event = null) : void
      {
         removeEventListener("addedToStage",init);
         time = new Date().time;
         stage.align = "TL";
         stage.scaleMode = "exactFit";
         StageReferance.setup(stage);
         if(stage.loaderInfo.parameters["config"] && String(stage.loaderInfo.parameters["config"]).length > 1)
         {
            _configURL = stage.loaderInfo.parameters["config"];
         }
         var loaderContext:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         LoaderManager.Instance.setup(loaderContext,String(Math.random()));
         ClassUtils.uiSourceDomain = loaderContext.applicationDomain;
         _configLoader = LoaderManager.Instance.creatLoader(_configURL,2);
         _configLoader.addEventListener("complete",__onConfigLoadComplete);
         LoaderManager.Instance.startLoad(_configLoader);
      }
      
      private function __onConfigLoadComplete(event:LoaderEvent) : void
      {
         _configLoader.removeEventListener("complete",__onConfigLoadComplete);
         var config:XML = new XML(event.loader.content);
         var temp:XMLList = config..update;
         for each(var node in temp)
         {
            LoaderSavingManager.parseUpdate(node);
         }
         temp = config..config;
         if(temp.length() > 0)
         {
            _config = temp[0];
            ComponentSetting.LANGUAGE = _config[0].LANGUAGE.@value;
            _requestPath = _config[0].REQUEST_PATH.@value;
            LayerManager.Instance.setup(StageReferance.stage);
            UIModuleLoader.Instance.setup(_config[0].FLASHSITE.@value,_config[0].BACKUP_FLASHSITE.@value);
            if(stage.loaderInfo.parameters["user"])
            {
               _user = stage.loaderInfo.parameters["user"];
            }
            if(stage.loaderInfo.parameters["key"])
            {
               _pass = stage.loaderInfo.parameters["key"];
            }
            if(stage.loaderInfo.parameters["rid"])
            {
               _rid = stage.loaderInfo.parameters["rid"];
            }
            _baiduEnterCode = stage.loaderInfo.parameters["enterCode"];
            lunchNormal();
            return;
         }
         throw new ErrorEvent("SELECTLIST_LOAD_ERROR",true,false,"Load config file fail! please try again later!");
      }
      
      private function lunchNormal() : void
      {
         _luncher = new NormalLuncher();
         _luncher.lunch(_config,_user,_pass,_rid,_baiduEnterCode);
      }
      
      private function createLogin() : void
      {
         var loader:URLLoader = new URLLoader();
         loader.addEventListener("complete",init);
         var url:URLRequest = new URLRequest("http://192.168.0.4:728/CreateLogin.aspx");
         var obj:URLVariables = new URLVariables();
         var t:uint = uint(new Date().getTime());
         var key:String = "QY-16-WAN-0668-2555555-7ROAD-dandantang-love777";
         obj["content"] = _user + "|" + _pass + "|" + String(t) + "|" + MD5.hash(_user + _pass + String(t) + key);
         url.data = obj;
         loader.load(url);
      }
   }
}

