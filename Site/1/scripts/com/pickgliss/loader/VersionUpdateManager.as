package com.pickgliss.loader
{
   import flash.utils.Dictionary;
   
   public class VersionUpdateManager
   {
      private static var _versionFileList:Dictionary = null;
      
      private static var _pathList:Dictionary;
      
      private static const _reg1:RegExp = /(\S*)flash/;
      
      private static const _reg2:RegExp = /[:|.|\/|\\]/g;
      
      private static const _reg3:RegExp = new RegExp("/","g");
      
      public function VersionUpdateManager()
      {
         super();
      }
      
      public static function get versionFileDic() : Dictionary
      {
         return _versionFileList;
      }
      
      public static function getLoadFilePath(param1:String) : String
      {
         var _loc4_:VersionFile = null;
         if(_pathList == null)
         {
            return param1;
         }
         var _loc5_:String = param1.toLowerCase();
         var _loc2_:int = param1.indexOf("?");
         if(_loc2_ != -1)
         {
            param1 = param1.substring(0,_loc2_);
         }
         param1 = param1.replace(_reg1,"flash").replace(_reg3,"\\").toLocaleLowerCase();
         param1 = param1.toLowerCase();
         for(var _loc3_ in _pathList)
         {
            if(_loc3_ != "")
            {
               if(_loc3_.indexOf(param1) != -1)
               {
                  _loc4_ = _pathList[_loc3_];
                  _loc5_ = _loc5_.replace(_loc4_.name,_loc4_.loadName);
                  break;
               }
            }
         }
         return _loc5_;
      }
      
      public static function getRealFilePath(param1:String) : String
      {
         if(_pathList == null)
         {
            return param1;
         }
         var _loc3_:* = param1;
         param1 = param1.replace(_reg1,"flash").replace(_reg3,"\\");
         for each(var _loc2_ in _pathList)
         {
            if(param1.indexOf(_loc2_.loadName) != -1)
            {
               _loc3_ = _loc3_.replace(_loc2_.loadName,_loc2_.name);
               break;
            }
         }
         return _loc3_;
      }
      
      public static function getFileByPath(param1:String) : VersionFile
      {
         var _loc3_:String = null;
         for each(var _loc2_ in _versionFileList)
         {
            _loc3_ = _loc2_.path.replace(_reg2,"-").toLocaleLowerCase();
            if(_loc3_ != null && _loc3_.indexOf(param1) != -1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function setVersionContent(param1:XML) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         _versionFileList = new Dictionary();
         _pathList = new Dictionary();
         var _loc3_:XMLList = param1..flash..file;
         var _loc4_:int = int(_loc3_.length());
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            analysisFileLoadName(addVersionFileToList(_loc3_[_loc7_]));
            _loc7_++;
         }
         var _loc2_:XMLList = param1..image..file;
         var _loc5_:int = int(_loc2_.length());
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            addVersionFileToList(_loc2_[_loc6_]);
            _loc6_++;
         }
      }
      
      private static function analysisFileLoadName(param1:VersionFile) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = param1.loadName;
         if(_loc2_ != "")
         {
            _loc3_ = param1.path.toLocaleLowerCase();
            if(_pathList[_loc3_] == null)
            {
               _pathList[_loc3_] = param1;
            }
         }
      }
      
      private static function addVersionFileToList(param1:XML) : VersionFile
      {
         var _loc2_:VersionFile = new VersionFile();
         var _loc3_:String = param1.@name;
         _loc2_.loadName = param1.@loadName;
         _loc2_.version = param1.@v;
         _loc2_.upNumber = param1.@u;
         _loc2_.name = getNameByUrl(_loc3_);
         _loc2_.path = _loc3_;
         _versionFileList[_loc2_.path] = _loc2_;
         return _loc2_;
      }
      
      private static function getNameByUrl(param1:String) : String
      {
         var _loc2_:int = param1.lastIndexOf("\\") + 1;
         var _loc4_:int = param1.length;
         return param1.substring(_loc2_,_loc4_);
      }
      
      private static function isFilter(param1:String) : Boolean
      {
         var _loc3_:String = param1.replace(_reg2,"-").toLocaleLowerCase();
         for(var _loc2_ in _pathList)
         {
            if(_loc3_.indexOf(_loc2_) != -1)
            {
               return true;
            }
         }
         return false;
      }
   }
}

