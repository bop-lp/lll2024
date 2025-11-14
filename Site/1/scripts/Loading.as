package
{
   import com.pickgliss.loader.LoaderSavingManager;
   import com.pickgliss.loader.VersionUpdateManager;
   import com.pickgliss.ui.ComponentSetting;
   import com.pickgliss.utils.MD5;
   import ddt.GlobalData;
   import ddt.manager.LoadingInfoManager;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.sendToURL;
   import flash.system.ApplicationDomain;
   import flash.system.Capabilities;
   import flash.system.LoaderContext;
   import yzhkof.debug.DebugSystem;
   
   [SWF(width="1000",height="600",frameRate="25",backgroundColor="#000000")]
   public class Loading extends Sprite
   {
      public static const LOADER_TOTAL_NUM:int = 13;
      
      private static const BG:Array = ["images/bg/1.jpg","images/bg/2.jpg","images/bg/3.jpg"];
      
      private var _configLoader:URLLoader;
      
      private var _config:XML;
      
      private var _flashSite:String;
      
      private var _requestPath:String;
      
      private var _user:String = "lihao5504";
      
      private var _pass:String = "111111";
      
      private var _configURL:String = "config7road.xml";
      
      private var _rid:String = "";
      
      private var _baiduEnterCode:String = "";
      
      private var _md5Loader:URLLoader;
      
      private var _md5URL:String = "";
      
      private var _md5Dic:Object;
      
      public function Loading()
      {
         super();
         _configURL = "config.xml";
         _md5URL = "md5.xml";
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener("addedToStage",init);
         }
      }
      
      public static function sendTo360Agent($config:XML, user:String, type:int) : void
      {
         var enable:Boolean = false;
         var sitePath:String = null;
         var start:Number = NaN;
         var end:Number = NaN;
         var serverID:String = null;
         var ur:URLRequest = null;
         var variable:URLVariables = null;
         if($config.EXTERNAL_INTERFACE_360.hasOwnProperty("@value"))
         {
            enable = $config.EXTERNAL_INTERFACE_360.@enable != "false";
            if(enable)
            {
               sitePath = $config.FILL_PATH.@value;
               start = sitePath.indexOf("server_id=") + 10;
               end = Number(sitePath.indexOf("&uid={uid}"));
               serverID = sitePath.slice(start,end);
               ur = new URLRequest($config.EXTERNAL_INTERFACE_360.@value);
               variable = new URLVariables();
               variable["game"] = "ddt";
               variable["server"] = serverID;
               variable["qid"] = user;
               variable["event"] = getEvent(type);
               variable["time"] = new Date().getTime();
               ur.data = variable;
               sendToURL(ur);
            }
         }
      }
      
      private static function getEvent(type:int) : String
      {
         switch(type)
         {
            case 0:
               return "pageload";
            case 1:
               return "beforeloadflash";
            case 2:
               return "flashloaded";
            case 3:
               return "playercreated";
            case 4:
               return "entergame";
            default:
               return "";
         }
      }
      
      private function init(event:Event = null) : void
      {
         stage.align = "TL";
         stage.scaleMode = "exactFit";
         SmallLoading.Instance.setup(this);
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
         var _loadingInfo:LoadingInfoManager = LoadingInfoManager.instance;
         if(stage.loaderInfo.parameters["pfkey"])
         {
            _loadingInfo.pfkey = stage.loaderInfo.parameters["pfkey"];
         }
         if(stage.loaderInfo.parameters["openid"])
         {
            _loadingInfo.openid = stage.loaderInfo.parameters["openid"];
         }
         if(stage.loaderInfo.parameters["pf"] && stage.loaderInfo.parameters["pf"] != "")
         {
            _loadingInfo.pf = stage.loaderInfo.parameters["pf"];
         }
         if(stage.loaderInfo.parameters["invkey"])
         {
            _loadingInfo.invkey = stage.loaderInfo.parameters["invkey"];
         }
         if(stage.loaderInfo.parameters["itime"])
         {
            _loadingInfo.itime = stage.loaderInfo.parameters["itime"];
         }
         if(stage.loaderInfo.parameters["custom"])
         {
            _loadingInfo.custom = stage.loaderInfo.parameters["custom"];
         }
         if(stage.loaderInfo.parameters["config"] && String(stage.loaderInfo.parameters["config"]).length > 1)
         {
            _configURL = stage.loaderInfo.parameters["config"];
         }
         _loadingInfo.user = _user;
         GlobalData.user = _user;
         _loadingInfo.key = _pass;
         _loadingInfo.configURL = _configURL;
         _baiduEnterCode = stage.loaderInfo.parameters["enterCode"];
         if(stage.loaderInfo.parameters["config"] && String(stage.loaderInfo.parameters["config"]).length > 1)
         {
            _configURL = stage.loaderInfo.parameters["config"];
         }
         tellVersion();
         loadConfig();
      }
      
      private function tellVersion() : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call("isSafeFlash",String(Capabilities.version.split(" ")[1]));
         }
      }
      
      private function loadConfig() : void
      {
         var loaderContext:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         _configLoader = new URLLoader();
         _configLoader.addEventListener("complete",__onConfigLoadComplete);
         _configLoader.load(new URLRequest(_configURL + "?rnd=" + Math.random().toString()));
      }
      
      private function __onConfigLoadComplete(event:Event) : void
      {
         var loader:URLLoader = null;
         var url:String = null;
         _configLoader.removeEventListener("complete",__onConfigLoadComplete);
         _config = new XML(event.target.data);
         LoadingInfoManager.instance.configXML = _config;
         GlobalData.setConfig(_config.config[0]);
         _requestPath = _config..config[0].REQUEST_PATH.@value;
         ComponentSetting.FLASHSITE = _config..config[0].FLASHSITE.@value;
         ComponentSetting.BACKUP_FLASHSITE = _config..config[0].BACKUP_FLASHSITE.@value;
         ComponentSetting.USEMD5 = _config..config[0].USE_MD5.@value == "true" ? true : false;
         if(_config..config[0].RESOURCE_UPFILE_NAME != null && _config..config[0].RESOURCE_UPFILE_NAME != undefined)
         {
            ComponentSetting.versionUpFileEnabel = true;
            ComponentSetting.versionUpFileName = _config..config[0].RESOURCE_UPFILE_NAME.@value;
         }
         if(stage.loaderInfo.parameters["user"])
         {
            _user = stage.loaderInfo.parameters["user"];
         }
         if(ComponentSetting.USEMD5)
         {
            _md5Loader = new URLLoader();
            _md5Loader.addEventListener("complete",__onMd5LoadComplete);
            _md5Loader.addEventListener("ioError",__md5IoErrorHandler);
            _md5Loader.load(new URLRequest(_md5URL + "?rnd=" + Math.random().toString()));
         }
         else if(ComponentSetting.versionUpFileEnabel)
         {
            loader = new URLLoader();
            loader.addEventListener("complete",__onVersionUpLoadComplete);
            url = ComponentSetting.versionUpFilePath + "?rnd=" + Math.random().toString();
            loader.load(new URLRequest(url));
         }
         else
         {
            loadSelectList();
         }
      }
      
      private function __onVersionUpLoadComplete(evt:Event) : void
      {
         var loader:URLLoader = evt.currentTarget as URLLoader;
         loader.removeEventListener("complete",__onVersionUpLoadComplete);
         var temData:XML = XML(loader.data);
         LoaderSavingManager.VersionStr = String(temData.@ver);
         LoaderSavingManager.updateNum = String(temData.@update);
         VersionUpdateManager.setVersionContent(temData);
         loadSelectList();
      }
      
      private function __md5IoErrorHandler(event:IOErrorEvent) : void
      {
         _md5Loader.removeEventListener("complete",__onMd5LoadComplete);
         _md5Loader.removeEventListener("ioError",__md5IoErrorHandler);
         if(ExternalInterface.available)
         {
            ExternalInterface.call("alert","load md5.xml have problem");
         }
      }
      
      private function __onMd5LoadComplete(event:Event) : void
      {
         var i:int = 0;
         var md5name:String = null;
         var md5:String = null;
         _md5Loader.removeEventListener("complete",__onMd5LoadComplete);
         _md5Dic = {};
         var xml:XML = XML(event.target.data);
         var xmlList:XMLList = xml..Item;
         for(i = 0; i < xmlList.length(); )
         {
            md5name = xmlList[i].@name;
            md5name = md5name.toLowerCase();
            md5 = xmlList[i].@md5;
            _md5Dic[md5name] = md5;
            i++;
         }
         ComponentSetting.md5Dic = _md5Dic;
         loadSelectList();
      }
      
      private function loadSelectList() : void
      {
         var variable:URLVariables = new URLVariables();
         variable["username"] = _user;
         variable["rnd"] = Math.random();
         var request:URLRequest = new URLRequest(_requestPath + "LoginSelectList.ashx");
         request.data = variable;
         var loader:URLLoader = new URLLoader();
         loader.addEventListener("complete",__onloadSelectListComplete);
         loader.addEventListener("ioError",__onloadSelectListError);
         loader.load(request);
      }
      
      private function __onloadSelectListError(event:IOErrorEvent) : void
      {
         throw new ErrorEvent("SELECTLIST_LOAD_ERROR",true,false,"Load selectList fail! please try again later!");
      }
      
      private function __onloadSelectListComplete(event:Event) : void
      {
         var registerLoading:RegisterLuncher = null;
         var registerLoading1:RegisterLuncher = null;
         var nickname:String = null;
         var sex:Boolean = false;
         var i:int = 0;
         var loader:Loader = null;
         var level:int = 0;
         var xmllist:XMLList = XML(event.target.data)..Item;
         var smsList:XMLList = XML(event.target.data)..sms;
         var smsStr:String = smsList[0].@smsIsOpen;
         GlobalData.type = smsStr == "true" ? 2 : 1;
         GlobalData.time = smsList[0].@time;
         if(xmllist.length() < 1)
         {
            registerLoading = new RegisterLuncher();
            addChild(registerLoading);
            registerLoading.lunch(_config,_user,_pass,_rid,_baiduEnterCode,false,"",true,_md5Dic);
         }
         else if(xmllist.length() == 1 && xmllist[0].@IsFirst <= 1)
         {
            registerLoading1 = new RegisterLuncher();
            addChild(registerLoading1);
            nickname = xmllist[0].@NickName;
            sex = xmllist[0].@Sex == "true";
            registerLoading1.lunch(_config,_user,_pass,_rid,_baiduEnterCode,true,nickname,sex,_md5Dic);
         }
         else
         {
            i = 0;
            while(i < xmllist.length())
            {
               if(level < xmllist[i].@Grade)
               {
                  level = int(xmllist[i].@Grade);
               }
               i++;
            }
            loader = new Loader();
            trace(stage.loaderInfo.loaderURL.replace("Loading.swf","DDT_Loading.swf"));
            loader.load(new URLRequest(stage.loaderInfo.loaderURL.replace("Loading.swf","DDT_Loading.swf") + "?rnd=" + Math.random()),new LoaderContext(false,ApplicationDomain.currentDomain));
            addChild(loader);
         }
         var pic:int = -1;
         if(level < 10)
         {
            pic = 0;
         }
         else if(level < 20)
         {
            pic = 1;
         }
         else if(level < 26)
         {
            pic = 2;
         }
         var showbg:Boolean = _config..config[0].SHOW_BACKGROUND.@value == "true";
         if(showbg && pic > -1 && ExternalInterface.available)
         {
            ExternalInterface.call("alterBackgroundImg",BG[pic]);
         }
         sendTo360Agent(_config..config[0],_user,1);
      }
      
      private function __loginComplte(event:Event) : void
      {
         event.currentTarget.removeEventListener("complete",__loginComplte);
         loadConfig();
      }
      
      private function createLogin() : void
      {
         GlobalData.user = _user;
         DebugSystem.init(stage);
         var loader:URLLoader = new URLLoader();
         loader.addEventListener("complete",__loginComplte);
         var url:URLRequest = new URLRequest("http://172.16.1.103:728/CreateLogin.aspx");
         var obj:URLVariables = new URLVariables();
         var t:uint = new Date().time;
         var key:String = "QY-16-WAN-0668-2555555-7ROAD-dandantang-love777";
         obj["content"] = _user + "|" + _pass + "|" + String(t) + "|" + MD5.hash(_user + _pass + String(t) + key);
         url.data = obj;
         loader.load(url);
      }
   }
}

