package ddt
{
   public class GlobalData
   {
      public static var user:String;
      
      public static var time:String;
      
      public static var type:int;
      
      public static var config:XML;
      
      public static var requestPath:String = "";
      
      public static var flashSite:String = "";
      
      public static var resFlashSite:String = "";
      
      public static var resourceSite:String = "";
      
      public static var language:String = "";
      
      public static var versionUpFileName:String = "resourceUpFile";
      
      public static var versionUpFileEnabel:Boolean;
      
      public static var loginPath:String = "";
      
      public function GlobalData()
      {
         super();
      }
      
      public static function setConfig(param1:XML) : void
      {
         flashSite = param1.FLASHSITE.@value;
         resourceSite = param1.SITE.@value;
         resFlashSite = param1.RESOURCE_SITE.@value;
         requestPath = param1.REQUEST_PATH.@value;
         language = param1.LANGUAGE.@value;
         loginPath = param1.LOGIN_PATH.@value;
         if(param1.RESOURCE_UPFILE_NAME != null)
         {
            versionUpFileEnabel = true;
            versionUpFileName = param1.RESOURCE_UPFILE_NAME.@value;
         }
         config = param1;
      }
   }
}

