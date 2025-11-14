package com.wirelust.as3zlib
{
   import com.wirelust.util.Cast;
   import flash.utils.ByteArray;
   
   public final class InfBlocks
   {
      private static const MANY:int = 1440;
      
      private static const Z_OK:int = 0;
      
      private static const Z_STREAM_END:int = 1;
      
      private static const Z_NEED_DICT:int = 2;
      
      private static const Z_ERRNO:int = -1;
      
      private static const Z_STREAM_ERROR:int = -2;
      
      private static const Z_DATA_ERROR:int = -3;
      
      private static const Z_MEM_ERROR:int = -4;
      
      private static const Z_BUF_ERROR:int = -5;
      
      private static const Z_VERSION_ERROR:int = -6;
      
      private static const TYPE:int = 0;
      
      private static const LENS:int = 1;
      
      private static const STORED:int = 2;
      
      private static const TABLE:int = 3;
      
      private static const BTREE:int = 4;
      
      private static const DTREE:int = 5;
      
      private static const CODES:int = 6;
      
      private static const DRY:int = 7;
      
      private static const DONE:int = 8;
      
      private static const BAD:int = 9;
      
      private static const inflate_mask:Array = new Array(0,1,3,7,15,31,63,127,255,511,1023,2047,4095,8191,16383,32767,65535);
      
      public static const border:Array = new Array(16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15);
      
      public var mode:int;
      
      public var left:int;
      
      public var table:int;
      
      public var index:int;
      
      public var blens:Array;
      
      public var bb:Array = [];
      
      public var tb:Array = [];
      
      public var codes:InfCodes = new InfCodes();
      
      public var last:int;
      
      public var bitk:int;
      
      public var bitb:int;
      
      public var hufts:Array;
      
      public var window:ByteArray;
      
      public var end:int;
      
      public var read:int;
      
      public var write:int;
      
      public var checkfn:Object;
      
      public var check:Number;
      
      public var inftree:InfTree = new InfTree();
      
      public function InfBlocks(param1:ZStream, param2:Object, param3:int)
      {
         super();
         hufts = [];
         window = new ByteArray();
         end = param3;
         this.checkfn = param2;
         mode = 0;
         reset(param1,null);
      }
      
      public function reset(param1:ZStream, param2:Array) : void
      {
         if(param2 != null)
         {
            param2[0] = check;
         }
         if(mode == 4 || mode == 5)
         {
         }
         if(mode == 6)
         {
            codes.free(param1);
         }
         mode = 0;
         bitk = 0;
         bitb = 0;
         read = write = 0;
         if(checkfn != null)
         {
            param1.adler = check = param1._adler.adler32(0,null,0,0);
         }
      }
      
      public function proc(param1:ZStream, param2:int) : int
      {
         var _loc14_:* = 0;
         var _loc4_:* = 0;
         var _loc10_:int = 0;
         var _loc17_:int = 0;
         var _loc6_:int = 0;
         var _loc15_:int = 0;
         var _loc7_:int = 0;
         var _loc16_:Array = null;
         var _loc18_:Array = null;
         var _loc3_:Array = null;
         var _loc8_:Array = null;
         var _loc11_:* = null;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         _loc17_ = param1.next_in_index;
         _loc6_ = param1.avail_in;
         _loc4_ = bitb;
         _loc10_ = bitk;
         _loc15_ = write;
         _loc7_ = _loc15_ < read ? read - _loc15_ - 1 : end - _loc15_;
         loop0:
         while(true)
         {
            switch(mode)
            {
               case 0:
                  while(_loc10_ < 3)
                  {
                     if(_loc6_ == 0)
                     {
                        bitb = _loc4_;
                        bitk = _loc10_;
                        param1.avail_in = _loc6_;
                        param1.total_in += _loc17_ - param1.next_in_index;
                        param1.next_in_index = _loc17_;
                        write = _loc15_;
                        return inflate_flush(param1,param2);
                     }
                     param2 = 0;
                     _loc6_--;
                     param1.next_in.position = _loc17_++;
                     _loc13_ = Cast.toByte(param1.next_in.readByte());
                     _loc4_ |= (_loc13_ & 0xFF) << _loc10_;
                     _loc10_ += 8;
                  }
                  _loc14_ = _loc4_ & 7;
                  last = _loc14_ & 1;
                  switch(_loc14_ >>> 1)
                  {
                     case 0:
                        _loc4_ >>>= 3;
                        _loc10_ -= 3;
                        _loc14_ = _loc10_ & 7;
                        _loc4_ >>>= _loc14_;
                        _loc10_ -= _loc14_;
                        mode = 1;
                        break;
                     case 1:
                        _loc16_ = new Array(1);
                        _loc18_ = new Array(1);
                        _loc3_ = [];
                        _loc3_[0] = [];
                        _loc8_ = [];
                        _loc8_[0] = [];
                        InfTree.inflate_trees_fixed(_loc16_,_loc18_,_loc3_,_loc8_,param1);
                        codes.init(_loc16_[0],_loc18_[0],_loc3_[0],0,_loc8_[0],0,param1);
                        _loc4_ >>>= 3;
                        _loc10_ -= 3;
                        mode = 6;
                        break;
                     case 2:
                        _loc4_ >>>= 3;
                        _loc10_ -= 3;
                        mode = 3;
                        break;
                     default:
                        break;
                     case 3:
                        _loc4_ >>>= 3;
                        _loc10_ -= 3;
                        mode = 9;
                        param1.msg = "invalid block type";
                        param2 = -3;
                        bitb = _loc4_;
                        bitk = _loc10_;
                        param1.avail_in = _loc6_;
                        param1.total_in += _loc17_ - param1.next_in_index;
                        param1.next_in_index = _loc17_;
                        write = _loc15_;
                        return inflate_flush(param1,param2);
                  }
                  break;
               case 1:
                  while(_loc10_ < 32)
                  {
                     if(_loc6_ == 0)
                     {
                        bitb = _loc4_;
                        bitk = _loc10_;
                        param1.avail_in = _loc6_;
                        param1.total_in += _loc17_ - param1.next_in_index;
                        param1.next_in_index = _loc17_;
                        write = _loc15_;
                        return inflate_flush(param1,param2);
                     }
                     param2 = 0;
                     _loc6_--;
                     _loc4_ |= (param1.next_in[_loc17_++] & 0xFF) << _loc10_;
                     _loc10_ += 8;
                  }
                  if((~_loc4_ >>> 16 & 0xFFFF) != (_loc4_ & 0xFFFF))
                  {
                     mode = 9;
                     param1.msg = "invalid stored block lengths";
                     param2 = -3;
                     bitb = _loc4_;
                     bitk = _loc10_;
                     param1.avail_in = _loc6_;
                     param1.total_in += _loc17_ - param1.next_in_index;
                     param1.next_in_index = _loc17_;
                     write = _loc15_;
                     return inflate_flush(param1,param2);
                  }
                  left = _loc4_ & 0xFFFF;
                  _loc4_ = _loc10_ = 0;
                  mode = left != 0 ? 2 : (last != 0 ? 7 : 0);
                  break;
               case 2:
                  if(_loc6_ == 0)
                  {
                     break loop0;
                  }
                  if(_loc7_ == 0)
                  {
                     if(_loc15_ == end && read != 0)
                     {
                        _loc15_ = 0;
                        _loc7_ = _loc15_ < read ? read - _loc15_ - 1 : end - _loc15_;
                     }
                     if(_loc7_ == 0)
                     {
                        write = _loc15_;
                        param2 = inflate_flush(param1,param2);
                        _loc15_ = write;
                        _loc7_ = _loc15_ < read ? read - _loc15_ - 1 : end - _loc15_;
                        if(_loc15_ == end && read != 0)
                        {
                           _loc15_ = 0;
                           _loc7_ = _loc15_ < read ? read - _loc15_ - 1 : end - _loc15_;
                        }
                        if(_loc7_ == 0)
                        {
                           bitb = _loc4_;
                           bitk = _loc10_;
                           param1.avail_in = _loc6_;
                           param1.total_in += _loc17_ - param1.next_in_index;
                           param1.next_in_index = _loc17_;
                           write = _loc15_;
                           return inflate_flush(param1,param2);
                        }
                     }
                  }
                  param2 = 0;
                  _loc14_ = left;
                  if(_loc14_ > _loc6_)
                  {
                     _loc14_ = _loc6_;
                  }
                  if(_loc14_ > _loc7_)
                  {
                     _loc14_ = _loc7_;
                  }
                  System.byteArrayCopy(param1.next_in,_loc17_,window,_loc15_,_loc14_);
                  _loc17_ += _loc14_;
                  _loc6_ -= _loc14_;
                  _loc15_ += _loc14_;
                  _loc7_ -= _loc14_;
                  if((left = left - _loc14_) == 0)
                  {
                     mode = last != 0 ? 7 : 0;
                  }
                  break;
               case 3:
                  while(_loc10_ < 14)
                  {
                     if(_loc6_ == 0)
                     {
                        bitb = _loc4_;
                        bitk = _loc10_;
                        param1.avail_in = _loc6_;
                        param1.total_in += _loc17_ - param1.next_in_index;
                        param1.next_in_index = _loc17_;
                        write = _loc15_;
                        return inflate_flush(param1,param2);
                     }
                     param2 = 0;
                     _loc6_--;
                     _loc4_ |= (param1.next_in[_loc17_++] & 0xFF) << _loc10_;
                     _loc10_ += 8;
                  }
                  table = _loc14_ = _loc4_ & 0x3FFF;
                  if((_loc14_ & 0x1F) > 29 || (_loc14_ >> 5 & 0x1F) > 29)
                  {
                     mode = 9;
                     param1.msg = "too many length or distance symbols";
                     param2 = -3;
                     bitb = _loc4_;
                     bitk = _loc10_;
                     param1.avail_in = _loc6_;
                     param1.total_in += _loc17_ - param1.next_in_index;
                     param1.next_in_index = _loc17_;
                     write = _loc15_;
                     return inflate_flush(param1,param2);
                  }
                  _loc14_ = 258 + (_loc14_ & 0x1F) + (_loc14_ >> 5 & 0x1F);
                  if(blens == null || blens.length < _loc14_)
                  {
                     blens = [];
                  }
                  else
                  {
                     _loc12_ = 0;
                     while(_loc12_ < _loc14_)
                     {
                        blens[_loc12_] = 0;
                        _loc12_++;
                     }
                  }
                  _loc4_ >>>= 14;
                  _loc10_ -= 14;
                  index = 0;
                  mode = 4;
               case 4:
                  while(index < 4 + (table >>> 10))
                  {
                     while(_loc10_ < 3)
                     {
                        if(_loc6_ == 0)
                        {
                           bitb = _loc4_;
                           bitk = _loc10_;
                           param1.avail_in = _loc6_;
                           param1.total_in += _loc17_ - param1.next_in_index;
                           param1.next_in_index = _loc17_;
                           write = _loc15_;
                           return inflate_flush(param1,param2);
                        }
                        param2 = 0;
                        _loc6_--;
                        _loc4_ |= (param1.next_in[_loc17_++] & 0xFF) << _loc10_;
                        _loc10_ += 8;
                     }
                     blens[border[index++]] = _loc4_ & 7;
                     _loc4_ >>>= 3;
                     _loc10_ -= 3;
                  }
                  while(index < 19)
                  {
                     blens[border[index++]] = 0;
                  }
                  bb[0] = 7;
                  _loc14_ = inftree.inflate_trees_bits(blens,bb,tb,hufts,param1);
                  if(_loc14_ != 0)
                  {
                     param2 = _loc14_;
                     if(param2 == -3)
                     {
                        blens = null;
                        mode = 9;
                     }
                     bitb = _loc4_;
                     bitk = _loc10_;
                     param1.avail_in = _loc6_;
                     param1.total_in += _loc17_ - param1.next_in_index;
                     param1.next_in_index = _loc17_;
                     write = _loc15_;
                     return inflate_flush(param1,param2);
                  }
                  index = 0;
                  mode = 5;
               case 5:
                  while(true)
                  {
                     _loc14_ = table;
                     if(index >= 258 + (_loc14_ & 0x1F) + (_loc14_ >> 5 & 0x1F))
                     {
                        break;
                     }
                     _loc14_ = int(bb[0]);
                     while(_loc10_ < _loc14_)
                     {
                        if(_loc6_ == 0)
                        {
                           bitb = _loc4_;
                           bitk = _loc10_;
                           param1.avail_in = _loc6_;
                           param1.total_in += _loc17_ - param1.next_in_index;
                           param1.next_in_index = _loc17_;
                           write = _loc15_;
                           return inflate_flush(param1,param2);
                        }
                        param2 = 0;
                        _loc6_--;
                        _loc4_ |= (param1.next_in[_loc17_++] & 0xFF) << _loc10_;
                        _loc10_ += 8;
                     }
                     if(tb[0] == -1)
                     {
                     }
                     _loc14_ = int(hufts[(tb[0] + (_loc4_ & inflate_mask[_loc14_])) * 3 + 1]);
                     _loc5_ = int(hufts[(tb[0] + (_loc4_ & inflate_mask[_loc14_])) * 3 + 2]);
                     if(_loc5_ < 16)
                     {
                        _loc4_ >>>= _loc14_;
                        _loc10_ -= _loc14_;
                        blens[index++] = _loc5_;
                     }
                     else
                     {
                        _loc12_ = _loc5_ == 18 ? 7 : _loc5_ - 14;
                        _loc9_ = _loc5_ == 18 ? 11 : 3;
                        while(_loc10_ < _loc14_ + _loc12_)
                        {
                           if(_loc6_ == 0)
                           {
                              bitb = _loc4_;
                              bitk = _loc10_;
                              param1.avail_in = _loc6_;
                              param1.total_in += _loc17_ - param1.next_in_index;
                              param1.next_in_index = _loc17_;
                              write = _loc15_;
                              return inflate_flush(param1,param2);
                           }
                           param2 = 0;
                           _loc6_--;
                           _loc4_ |= (param1.next_in[_loc17_++] & 0xFF) << _loc10_;
                           _loc10_ += 8;
                        }
                        _loc4_ >>>= _loc14_;
                        _loc10_ -= _loc14_;
                        _loc9_ += _loc4_ & inflate_mask[_loc12_];
                        _loc4_ >>>= _loc12_;
                        _loc10_ -= _loc12_;
                        _loc12_ = index;
                        _loc14_ = table;
                        if(_loc12_ + _loc9_ > 258 + (_loc14_ & 0x1F) + (_loc14_ >> 5 & 0x1F) || _loc5_ == 16 && _loc12_ < 1)
                        {
                           blens = null;
                           mode = 9;
                           param1.msg = "invalid bit length repeat";
                           param2 = -3;
                           bitb = _loc4_;
                           bitk = _loc10_;
                           param1.avail_in = _loc6_;
                           param1.total_in += _loc17_ - param1.next_in_index;
                           param1.next_in_index = _loc17_;
                           write = _loc15_;
                           return inflate_flush(param1,param2);
                        }
                        _loc5_ = int(_loc5_ == 16 ? blens[_loc12_ - 1] : 0);
                        do
                        {
                           blens[_loc12_++] = _loc5_;
                           _loc9_--;
                        }
                        while(_loc9_ != 0);
                        
                        index = _loc12_;
                     }
                  }
                  tb[0] = -1;
                  _loc16_ = [];
                  _loc18_ = [];
                  _loc3_ = [];
                  _loc8_ = [];
                  _loc16_[0] = 9;
                  _loc18_[0] = 6;
                  _loc14_ = table;
                  _loc14_ = inftree.inflate_trees_dynamic(257 + (_loc14_ & 0x1F),1 + (_loc14_ >> 5 & 0x1F),blens,_loc16_,_loc18_,_loc3_,_loc8_,hufts,param1);
                  if(_loc14_ != 0)
                  {
                     if(_loc14_ == -3)
                     {
                        blens = null;
                        mode = 9;
                     }
                     param2 = _loc14_;
                     bitb = _loc4_;
                     bitk = _loc10_;
                     param1.avail_in = _loc6_;
                     param1.total_in += _loc17_ - param1.next_in_index;
                     param1.next_in_index = _loc17_;
                     write = _loc15_;
                     return inflate_flush(param1,param2);
                  }
                  codes.init(_loc16_[0],_loc18_[0],hufts,_loc3_[0],hufts,_loc8_[0],param1);
                  mode = 6;
               case 6:
                  bitb = _loc4_;
                  bitk = _loc10_;
                  param1.avail_in = _loc6_;
                  param1.total_in += _loc17_ - param1.next_in_index;
                  param1.next_in_index = _loc17_;
                  write = _loc15_;
                  param2 = codes.proc(this,param1,param2);
                  if(param2 != 1)
                  {
                     return inflate_flush(param1,param2);
                  }
                  param2 = 0;
                  codes.free(param1);
                  _loc17_ = param1.next_in_index;
                  _loc6_ = param1.avail_in;
                  _loc4_ = bitb;
                  _loc10_ = bitk;
                  _loc15_ = write;
                  _loc7_ = _loc15_ < read ? read - _loc15_ - 1 : end - _loc15_;
                  if(last == 0)
                  {
                     mode = 0;
                     continue;
                  }
                  mode = 7;
               case 7:
                  write = _loc15_;
                  param2 = inflate_flush(param1,param2);
                  _loc15_ = write;
                  _loc7_ = _loc15_ < read ? read - _loc15_ - 1 : end - _loc15_;
                  if(read != write)
                  {
                     bitb = _loc4_;
                     bitk = _loc10_;
                     param1.avail_in = _loc6_;
                     param1.total_in += _loc17_ - param1.next_in_index;
                     param1.next_in_index = _loc17_;
                     write = _loc15_;
                     return inflate_flush(param1,param2);
                  }
                  mode = 8;
               case 8:
                  param2 = 1;
                  bitb = _loc4_;
                  bitk = _loc10_;
                  param1.avail_in = _loc6_;
                  break;
               case 9:
                  param2 = -3;
                  bitb = _loc4_;
                  bitk = _loc10_;
                  param1.avail_in = _loc6_;
                  param1.total_in += _loc17_ - param1.next_in_index;
                  param1.next_in_index = _loc17_;
                  write = _loc15_;
                  return inflate_flush(param1,param2);
               default:
                  param2 = -2;
                  bitb = _loc4_;
                  bitk = _loc10_;
                  param1.avail_in = _loc6_;
                  param1.total_in += _loc17_ - param1.next_in_index;
                  param1.next_in_index = _loc17_;
                  write = _loc15_;
                  return inflate_flush(param1,param2);
            }
            param1.total_in += _loc17_ - param1.next_in_index;
            param1.next_in_index = _loc17_;
            write = _loc15_;
            return inflate_flush(param1,param2);
         }
         bitb = _loc4_;
         bitk = _loc10_;
         param1.avail_in = _loc6_;
         param1.total_in += _loc17_ - param1.next_in_index;
         param1.next_in_index = _loc17_;
         write = _loc15_;
         return inflate_flush(param1,param2);
      }
      
      public function free(param1:ZStream) : void
      {
         reset(param1,null);
         window = null;
         hufts = null;
      }
      
      public function set_dictionary(param1:ByteArray, param2:int, param3:int) : void
      {
         System.byteArrayCopy(param1,param2,window,0,param3);
         read = write = param3;
      }
      
      public function sync_point() : int
      {
         return mode == 1 ? 1 : 0;
      }
      
      public function inflate_flush(param1:ZStream, param2:int) : int
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = param1.next_out_index;
         _loc3_ = read;
         _loc5_ = (_loc3_ <= write ? write : end) - _loc3_;
         if(_loc5_ > param1.avail_out)
         {
            _loc5_ = param1.avail_out;
         }
         if(_loc5_ != 0 && param2 == -5)
         {
            param2 = 0;
         }
         param1.avail_out -= _loc5_;
         param1.total_out += _loc5_;
         if(checkfn != null)
         {
            param1.adler = check = param1._adler.adler32(check,window,_loc3_,_loc5_);
         }
         System.byteArrayCopy(window,_loc3_,param1.next_out,_loc4_,_loc5_);
         _loc4_ += _loc5_;
         _loc3_ += _loc5_;
         if(_loc3_ == end)
         {
            _loc3_ = 0;
            if(write == end)
            {
               write = 0;
            }
            _loc5_ = write - _loc3_;
            if(_loc5_ > param1.avail_out)
            {
               _loc5_ = param1.avail_out;
            }
            if(_loc5_ != 0 && param2 == -5)
            {
               param2 = 0;
            }
            param1.avail_out -= _loc5_;
            param1.total_out += _loc5_;
            if(checkfn != null)
            {
               param1.adler = check = param1._adler.adler32(check,window,_loc3_,_loc5_);
            }
            System.byteArrayCopy(window,_loc3_,param1.next_out,_loc4_,_loc5_);
            _loc4_ += _loc5_;
            _loc3_ += _loc5_;
         }
         param1.next_out_index = _loc4_;
         read = _loc3_;
         return param2;
      }
   }
}

