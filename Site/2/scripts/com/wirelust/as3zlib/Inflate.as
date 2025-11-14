package com.wirelust.as3zlib
{
   import flash.utils.ByteArray;
   
   public final class Inflate
   {
      private static const MAX_WBITS:int = 15;
      
      private static const PRESET_DICT:int = 32;
      
      public static const Z_NO_FLUSH:int = 0;
      
      public static const Z_PARTIAL_FLUSH:int = 1;
      
      public static const Z_SYNC_FLUSH:int = 2;
      
      public static const Z_FULL_FLUSH:int = 3;
      
      public static const Z_FINISH:int = 4;
      
      private static const Z_DEFLATED:int = 8;
      
      private static const Z_OK:int = 0;
      
      private static const Z_STREAM_END:int = 1;
      
      private static const Z_NEED_DICT:int = 2;
      
      private static const Z_ERRNO:int = -1;
      
      private static const Z_STREAM_ERROR:int = -2;
      
      private static const Z_DATA_ERROR:int = -3;
      
      private static const Z_MEM_ERROR:int = -4;
      
      private static const Z_BUF_ERROR:int = -5;
      
      private static const Z_VERSION_ERROR:int = -6;
      
      public static const METHOD:int = 0;
      
      public static const FLAG:int = 1;
      
      public static const DICT4:int = 2;
      
      public static const DICT3:int = 3;
      
      public static const DICT2:int = 4;
      
      public static const DICT1:int = 5;
      
      public static const DICT0:int = 6;
      
      public static const BLOCKS:int = 7;
      
      public static const CHECK4:int = 8;
      
      public static const CHECK3:int = 9;
      
      public static const CHECK2:int = 10;
      
      public static const CHECK1:int = 11;
      
      public static const DONE:int = 12;
      
      public static const BAD:int = 13;
      
      private static var mark:Array = new Array(0,0,255,255);
      
      public var mode:int;
      
      public var method:int;
      
      public var was:Array = [];
      
      public var need:Number;
      
      public var marker:int;
      
      public var nowrap:int;
      
      public var wbits:int;
      
      public var blocks:InfBlocks;
      
      public function Inflate()
      {
         super();
      }
      
      public function inflateReset(param1:ZStream) : int
      {
         if(param1 == null || param1.istate == null)
         {
            return -2;
         }
         param1.total_in = param1.total_out = 0;
         param1.msg = null;
         param1.istate.mode = param1.istate.nowrap != 0 ? 7 : 0;
         param1.istate.blocks.reset(param1,null);
         return 0;
      }
      
      public function inflateEnd(param1:ZStream) : int
      {
         if(blocks != null)
         {
            blocks.free(param1);
         }
         blocks = null;
         return 0;
      }
      
      public function inflateInit(param1:ZStream, param2:int) : int
      {
         param1.msg = null;
         blocks = null;
         nowrap = 0;
         if(param2 < 0)
         {
            param2 = -param2;
            nowrap = 1;
         }
         if(param2 < 8 || param2 > 15)
         {
            inflateEnd(param1);
            return -2;
         }
         wbits = param2;
         param1.istate.blocks = new InfBlocks(param1,param1.istate.nowrap != 0 ? null : this,1 << param2);
         inflateReset(param1);
         return 0;
      }
      
      public function inflate(param1:ZStream, param2:int) : int
      {
         var _loc4_:* = 0;
         var _loc3_:* = 0;
         var _loc5_:int = 0;
         if(param1 == null || param1.istate == null || param1.next_in == null)
         {
            return -2;
         }
         param2 = param2 == 4 ? -5 : 0;
         _loc4_ = -5;
         loop0:
         while(true)
         {
            switch(param1.istate.mode)
            {
               case 0:
                  if(param1.avail_in == 0)
                  {
                     break loop0;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  if(((param1.istate.method = param1.next_in[param1.next_in_index++]) & 0x0F) != 8)
                  {
                     param1.istate.mode = 13;
                     param1.msg = "unknown compression method";
                     param1.istate.marker = 5;
                     continue;
                  }
                  if((param1.istate.method >> 4) + 8 > param1.istate.wbits)
                  {
                     param1.istate.mode = 13;
                     param1.msg = "invalid window size";
                     param1.istate.marker = 5;
                     continue;
                  }
                  param1.istate.mode = 1;
               case 1:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  _loc3_ = param1.next_in[param1.next_in_index++] & 0xFF;
                  _loc5_ = ((param1.istate.method << 8) + _loc3_) % 31;
                  if(_loc5_ != 0)
                  {
                     param1.istate.mode = 13;
                     param1.msg = "incorrect header check";
                     param1.istate.marker = 5;
                     continue;
                  }
                  if((_loc3_ & 0x20) == 0)
                  {
                     param1.istate.mode = 7;
                     continue;
                  }
                  param1.istate.mode = 2;
               case 2:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  param1.istate.need = (param1.next_in[param1.next_in_index++] & 0xFF) << 24 & 4278190080;
                  param1.istate.mode = 3;
               case 3:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  param1.istate.need += (param1.next_in[param1.next_in_index++] & 0xFF) << 16 & 0xFF0000;
                  param1.istate.mode = 4;
               case 4:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  param1.istate.need += (param1.next_in[param1.next_in_index++] & 0xFF) << 8 & 0xFF00;
                  param1.istate.mode = 5;
               case 5:
                  break;
               case 6:
                  param1.istate.mode = 13;
                  param1.msg = "need dictionary";
                  param1.istate.marker = 0;
                  return -2;
               case 7:
                  _loc4_ = param1.istate.blocks.proc(param1,_loc4_);
                  if(_loc4_ == -3)
                  {
                     param1.istate.mode = 13;
                     param1.istate.marker = 0;
                     continue;
                  }
                  if(_loc4_ == 0)
                  {
                     _loc4_ = param2;
                  }
                  if(_loc4_ != 1)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.istate.blocks.reset(param1,param1.istate.was);
                  if(param1.istate.nowrap != 0)
                  {
                     param1.istate.mode = 12;
                     continue;
                  }
                  param1.istate.mode = 8;
               case 8:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  param1.istate.need = (param1.next_in[param1.next_in_index++] & 0xFF) << 24 & 4278190080;
                  param1.istate.mode = 9;
               case 9:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  param1.istate.need += (param1.next_in[param1.next_in_index++] & 0xFF) << 16 & 0xFF0000;
                  param1.istate.mode = 10;
               case 10:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  param1.istate.need += (param1.next_in[param1.next_in_index++] & 0xFF) << 8 & 0xFF00;
                  param1.istate.mode = 11;
               case 11:
                  if(param1.avail_in == 0)
                  {
                     return _loc4_;
                  }
                  _loc4_ = param2;
                  param1.avail_in--;
                  param1.total_in++;
                  param1.istate.need += param1.next_in[param1.next_in_index++] & 0xFF;
                  if(int(param1.istate.was[0]) != int(param1.istate.need))
                  {
                     param1.istate.mode = 13;
                     param1.msg = "incorrect data check";
                     param1.istate.marker = 5;
                     continue;
                  }
                  param1.istate.mode = 12;
               case 12:
                  return 1;
               case 13:
                  return -3;
               default:
                  return -2;
            }
            if(param1.avail_in == 0)
            {
               return _loc4_;
            }
            _loc4_ = param2;
            param1.avail_in--;
            param1.total_in++;
            param1.istate.need += param1.next_in[param1.next_in_index++] & 0xFF;
            param1.adler = param1.istate.need;
            param1.istate.mode = 6;
            return 2;
         }
         return _loc4_;
      }
      
      public function inflateSetDictionary(param1:ZStream, param2:ByteArray, param3:int) : int
      {
         var _loc4_:int = 0;
         var _loc5_:* = param3;
         if(param1 == null || param1.istate == null || param1.istate.mode != 6)
         {
            return -2;
         }
         if(param1._adler.adler32(1,param2,0,param3) != param1.adler)
         {
            return -3;
         }
         param1.adler = param1._adler.adler32(0,null,0,0);
         if(_loc5_ >= 1 << param1.istate.wbits)
         {
            _loc5_ = (1 << param1.istate.wbits) - 1;
            _loc4_ = param3 - _loc5_;
         }
         param1.istate.blocks.set_dictionary(param2,_loc4_,_loc5_);
         param1.istate.mode = 7;
         return 0;
      }
      
      public function inflateSync(param1:ZStream) : int
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1 == null || param1.istate == null)
         {
            return -2;
         }
         if(param1.istate.mode != 13)
         {
            param1.istate.mode = 13;
            param1.istate.marker = 0;
         }
         _loc5_ = param1.avail_in;
         if(_loc5_ == 0)
         {
            return -5;
         }
         _loc4_ = param1.next_in_index;
         _loc6_ = param1.istate.marker;
         while(_loc5_ != 0 && _loc6_ < 4)
         {
            if(param1.next_in[_loc4_] == mark[_loc6_])
            {
               _loc6_++;
            }
            else if(param1.next_in[_loc4_] != 0)
            {
               _loc6_ = 0;
            }
            else
            {
               _loc6_ = 4 - _loc6_;
            }
            _loc4_++;
            _loc5_--;
         }
         param1.total_in += _loc4_ - param1.next_in_index;
         param1.next_in_index = _loc4_;
         param1.avail_in = _loc5_;
         param1.istate.marker = _loc6_;
         if(_loc6_ != 4)
         {
            return -3;
         }
         _loc3_ = param1.total_in;
         _loc2_ = param1.total_out;
         inflateReset(param1);
         param1.total_in = _loc3_;
         param1.total_out = _loc2_;
         param1.istate.mode = 7;
         return 0;
      }
      
      public function inflateSyncPoint(param1:ZStream) : int
      {
         if(param1 == null || param1.istate == null || param1.istate.blocks == null)
         {
            return -2;
         }
         return param1.istate.blocks.sync_point();
      }
   }
}

