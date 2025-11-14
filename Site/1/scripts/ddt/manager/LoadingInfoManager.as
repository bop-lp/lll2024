package ddt.manager
{
   public class LoadingInfoManager
   {
      public static const QQ_GAME:String = "qqgame";
      
      public static const QQ_ZONE:String = "qzone";
      
      public static const SEVEN_ROAD:String = "sevenroad";
      
      public static const GAME4399:String = "4399";
      
      private static var _loadingInfoManager:LoadingInfoManager;
      
      public var user:String;
      
      public var key:String;
      
      public var openid:String;
      
      public var pf:String = "sevenroad";
      
      public var pfkey:String;
      
      public var invkey:String;
      
      public var itime:String;
      
      public var custom:String;
      
      public var configURL:String;
      
      private var _configXML:XML;
      
      public var site:String;
      
      public var backSite:String;
      
      public var requestPath:String;
      
      public var flashSite:String;
      
      public var loginPath:String;
      
      public var language:String;
      
      public var isRegister:Boolean;
      
      public var qqNickName:String;
      
      public var qqSex:Boolean;
      
      public var trainerEnable:Boolean;
      
      public function LoadingInfoManager()
      {
         super();
      }
      
      public static function getRequestPath(param1:String, param2:Boolean = false) : String
      {
         return _loadingInfoManager.requestPath + param1 + (param2 ? "?rn=" + Math.random() : "");
      }
      
      public static function getFlashPath(param1:String) : String
      {
         return _loadingInfoManager.flashSite + param1;
      }
      
      public static function get instance() : LoadingInfoManager
      {
         if(_loadingInfoManager == null)
         {
            _loadingInfoManager = new LoadingInfoManager();
         }
         return _loadingInfoManager;
      }
      
      public function get configXML() : XML
      {
         return _configXML;
      }
      
      public function set configXML(param1:XML) : void
      {
         _configXML = param1;
         site = _configXML.SITE.@value;
         requestPath = _configXML.REQUEST_PATH.@value;
         flashSite = _configXML.FLASHSITE.@value;
         language = _configXML.LANGUAGE.@value;
         loginPath = _configXML.LOGIN_PATH.@value;
      }
   }
}

