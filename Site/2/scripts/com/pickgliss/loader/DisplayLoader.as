package com.pickgliss.loader
{
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class DisplayLoader extends BaseLoader
   {
      public static var Context:LoaderContext;
      
      protected var _displayLoader:Loader = new Loader();
      
      public function DisplayLoader(param1:int, param2:String)
      {
         super(param1,param2,null);
      }
      
      override public function loadFromBytes(param1:ByteArray) : void
      {
         super.loadFromBytes(param1);
         _displayLoader.contentLoaderInfo.addEventListener("complete",__onContentLoadComplete);
         _displayLoader.contentLoaderInfo.addEventListener("ioError",__onIoError);
         if(type == 4 || type == 8)
         {
            _displayLoader.loadBytes(param1,Context);
         }
         else
         {
            _displayLoader.loadBytes(param1);
         }
      }
      
      private function __onIoError(param1:IOErrorEvent) : void
      {
         _displayLoader.contentLoaderInfo.removeEventListener("ioError",__onIoError);
         throw new Error(param1.text + " url: " + _url);
      }
      
      protected function __onContentLoadComplete(param1:Event) : void
      {
         trace("load useTime : " + (String(getTimer() - _starTime)) + "  url:" + url);
         _displayLoader.contentLoaderInfo.removeEventListener("complete",__onContentLoadComplete);
         _displayLoader.contentLoaderInfo.removeEventListener("ioError",__onIoError);
         fireCompleteEvent();
         _displayLoader.unload();
         _displayLoader = null;
      }
      
      override protected function __onDataLoadComplete(param1:Event) : void
      {
         removeEvent();
         _loader.close();
         if(_loader.data.length == 0)
         {
            return;
         }
         LoaderSavingManager.cacheFile(_url,_loader.data,true);
         loadFromBytes(_loader.data);
      }
      
      override public function get content() : *
      {
         return _displayLoader.content;
      }
      
      override protected function getLoadDataFormat() : String
      {
         return "binary";
      }
      
      override public function get type() : int
      {
         return 1;
      }
   }
}

