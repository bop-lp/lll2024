package com.wirelust.as3zlib
{
   internal final class InfCodes
   {
      private static const BADCODE:int = 9;
      
      private static const COPY:int = 5;
      
      private static const DIST:int = 3;
      
      private static const DISTEXT:int = 4;
      
      private static const END:int = 8;
      
      private static const LEN:int = 1;
      
      private static const LENEXT:int = 2;
      
      private static const LIT:int = 6;
      
      private static const START:int = 0;
      
      private static const WASH:int = 7;
      
      private static const Z_BUF_ERROR:int = -5;
      
      private static const Z_DATA_ERROR:int = -3;
      
      private static const Z_ERRNO:int = -1;
      
      private static const Z_MEM_ERROR:int = -4;
      
      private static const Z_NEED_DICT:int = 2;
      
      private static const Z_OK:int = 0;
      
      private static const Z_STREAM_END:int = 1;
      
      private static const Z_STREAM_ERROR:int = -2;
      
      private static const Z_VERSION_ERROR:int = -6;
      
      private static const inflate_mask:Array = new Array(0,1,3,7,15,31,63,127,255,511,1023,2047,4095,8191,16383,32767,65535);
      
      public var dbits:uint;
      
      public var dist:int;
      
      public var dtree:Array;
      
      public var dtree_index:int;
      
      public var getBits:int;
      
      public var lbits:uint;
      
      public var len:int;
      
      public var lit:int;
      
      public var ltree:Array;
      
      public var ltree_index:int;
      
      public var mode:int;
      
      public var need:int;
      
      public var tree:Array;
      
      public var tree_index:int = 0;
      
      public function InfCodes()
      {
         super();
      }
      
      public function free(param1:ZStream) : void
      {
      }
      
      public function inflate_fast(param1:int, param2:int, param3:Array, param4:int, param5:Array, param6:int, param7:InfBlocks, param8:ZStream) : int
      {
         var _loc17_:* = 0;
         var _loc13_:* = null;
         var _loc22_:* = 0;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc16_:int = 0;
         var _loc21_:int = 0;
         var _loc14_:int = 0;
         var _loc20_:int = 0;
         var _loc15_:int = 0;
         var _loc24_:int = 0;
         var _loc19_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc18_:int = 0;
         var _loc23_:int = 0;
         _loc21_ = param8.next_in_index;
         _loc14_ = param8.avail_in;
         _loc11_ = param7.bitb;
         _loc16_ = param7.bitk;
         _loc20_ = param7.write;
         _loc15_ = _loc20_ < param7.read ? param7.read - _loc20_ - 1 : param7.end - _loc20_;
         _loc24_ = int(inflate_mask[param1]);
         _loc19_ = int(inflate_mask[param2]);
         do
         {
            while(_loc16_ < 20)
            {
               _loc14_--;
               _loc11_ |= (param8.next_in[_loc21_++] & 0xFF) << _loc16_;
               _loc16_ += 8;
            }
            _loc17_ = _loc11_ & _loc24_;
            _loc13_ = param3;
            _loc22_ = param4;
            _loc23_ = (_loc22_ + _loc17_) * 3;
            _loc10_ = int(_loc13_[_loc23_]);
            if(_loc10_ == 0)
            {
               _loc11_ >>= _loc13_[_loc23_ + 1];
               _loc16_ -= _loc13_[_loc23_ + 1];
               param7.window[_loc20_++] = _loc13_[_loc23_ + 2];
               _loc15_--;
            }
            else
            {
               while(true)
               {
                  _loc11_ >>= _loc13_[_loc23_ + 1];
                  _loc16_ -= _loc13_[_loc23_ + 1];
                  if((_loc10_ & 0x10) != 0)
                  {
                     _loc10_ &= 15;
                     _loc12_ = _loc13_[_loc23_ + 2] + (_loc11_ & inflate_mask[_loc10_]);
                     _loc11_ >>= _loc10_;
                     _loc16_ -= _loc10_;
                     while(_loc16_ < 15)
                     {
                        _loc14_--;
                        _loc11_ |= (param8.next_in[_loc21_++] & 0xFF) << _loc16_;
                        _loc16_ += 8;
                     }
                     _loc17_ = _loc11_ & _loc19_;
                     _loc13_ = param5;
                     _loc22_ = param6;
                     _loc23_ = (_loc22_ + _loc17_) * 3;
                     _loc10_ = int(_loc13_[_loc23_]);
                     while(true)
                     {
                        _loc11_ >>= _loc13_[_loc23_ + 1];
                        _loc16_ -= _loc13_[_loc23_ + 1];
                        if((_loc10_ & 0x10) != 0)
                        {
                           break;
                        }
                        if((_loc10_ & 0x40) != 0)
                        {
                           param8.msg = "invalid distance code";
                           _loc12_ = param8.avail_in - _loc14_;
                           _loc12_ = _loc16_ >> 3 < _loc12_ ? _loc16_ >> 3 : _loc12_;
                           _loc14_ += _loc12_;
                           _loc21_ -= _loc12_;
                           _loc16_ -= _loc12_ << 3;
                           param7.bitb = _loc11_;
                           param7.bitk = _loc16_;
                           param8.avail_in = _loc14_;
                           param8.total_in += _loc21_ - param8.next_in_index;
                           param8.next_in_index = _loc21_;
                           param7.write = _loc20_;
                           return -3;
                        }
                        _loc17_ += _loc13_[_loc23_ + 2];
                        _loc17_ = _loc17_ + (_loc11_ & inflate_mask[_loc10_]);
                        _loc23_ = (_loc22_ + _loc17_) * 3;
                        _loc10_ = int(_loc13_[_loc23_]);
                     }
                     _loc10_ &= 15;
                     while(_loc16_ < _loc10_)
                     {
                        _loc14_--;
                        _loc11_ |= (param8.next_in[_loc21_++] & 0xFF) << _loc16_;
                        _loc16_ += 8;
                     }
                     _loc9_ = _loc13_[_loc23_ + 2] + (_loc11_ & inflate_mask[_loc10_]);
                     _loc11_ >>= _loc10_;
                     _loc16_ -= _loc10_;
                     _loc15_ -= _loc12_;
                     if(_loc20_ >= _loc9_)
                     {
                        _loc18_ = _loc20_ - _loc9_;
                        if(_loc20_ - _loc18_ > 0 && 2 > _loc20_ - _loc18_)
                        {
                           param7.window[_loc20_++] = param7.window[_loc18_++];
                           param7.window[_loc20_++] = param7.window[_loc18_++];
                           _loc12_ -= 2;
                        }
                        else
                        {
                           System.byteArrayCopy(param7.window,_loc18_,param7.window,_loc20_,2);
                           _loc20_ += 2;
                           _loc18_ += 2;
                           _loc12_ -= 2;
                        }
                     }
                     else
                     {
                        _loc18_ = _loc20_ - _loc9_;
                        while(true)
                        {
                           _loc18_ += param7.end;
                           if(_loc18_ >= 0)
                           {
                              break;
                           }
                        }
                        _loc10_ = param7.end - _loc18_;
                        if(_loc12_ > _loc10_)
                        {
                           _loc12_ -= _loc10_;
                           if(_loc20_ - _loc18_ > 0 && _loc10_ > _loc20_ - _loc18_)
                           {
                              do
                              {
                                 param7.window[_loc20_++] = param7.window[_loc18_++];
                                 _loc10_--;
                              }
                              while(_loc10_ != 0);
                              
                           }
                           else
                           {
                              System.byteArrayCopy(param7.window,_loc18_,param7.window,_loc20_,_loc10_);
                              _loc20_ += _loc10_;
                              _loc18_ += _loc10_;
                              _loc10_ = 0;
                           }
                           _loc18_ = 0;
                        }
                     }
                     if(_loc20_ - _loc18_ > 0 && _loc12_ > _loc20_ - _loc18_)
                     {
                        do
                        {
                           param7.window[_loc20_++] = param7.window[_loc18_++];
                           _loc12_--;
                        }
                        while(_loc12_ != 0);
                        
                     }
                     else
                     {
                        System.byteArrayCopy(param7.window,_loc18_,param7.window,_loc20_,_loc12_);
                        _loc20_ += _loc12_;
                        _loc18_ += _loc12_;
                        _loc12_ = 0;
                     }
                     break;
                  }
                  if((_loc10_ & 0x40) != 0)
                  {
                     if((_loc10_ & 0x20) != 0)
                     {
                        _loc12_ = param8.avail_in - _loc14_;
                        _loc12_ = _loc16_ >> 3 < _loc12_ ? _loc16_ >> 3 : _loc12_;
                        _loc14_ += _loc12_;
                        _loc21_ -= _loc12_;
                        _loc16_ -= _loc12_ << 3;
                        param7.bitb = _loc11_;
                        param7.bitk = _loc16_;
                        param8.avail_in = _loc14_;
                        param8.total_in += _loc21_ - param8.next_in_index;
                        param8.next_in_index = _loc21_;
                        param7.write = _loc20_;
                        return 1;
                     }
                     param8.msg = "invalid literal/length code";
                     _loc12_ = param8.avail_in - _loc14_;
                     _loc12_ = _loc16_ >> 3 < _loc12_ ? _loc16_ >> 3 : _loc12_;
                     _loc14_ += _loc12_;
                     _loc21_ -= _loc12_;
                     _loc16_ -= _loc12_ << 3;
                     param7.bitb = _loc11_;
                     param7.bitk = _loc16_;
                     param8.avail_in = _loc14_;
                     param8.total_in += _loc21_ - param8.next_in_index;
                     param8.next_in_index = _loc21_;
                     param7.write = _loc20_;
                     return -3;
                  }
                  _loc17_ += _loc13_[_loc23_ + 2];
                  _loc17_ = _loc17_ + (_loc11_ & inflate_mask[_loc10_]);
                  _loc23_ = (_loc22_ + _loc17_) * 3;
                  _loc10_ = int(_loc13_[_loc23_]);
                  if(_loc10_ == 0)
                  {
                     _loc11_ >>= _loc13_[_loc23_ + 1];
                     _loc16_ -= _loc13_[_loc23_ + 1];
                     param7.window[_loc20_++] = _loc13_[_loc23_ + 2];
                     _loc15_--;
                     break;
                  }
               }
            }
         }
         while(_loc15_ >= 258 && _loc14_ >= 10);
         
         _loc12_ = param8.avail_in - _loc14_;
         _loc12_ = _loc16_ >> 3 < _loc12_ ? _loc16_ >> 3 : _loc12_;
         _loc14_ += _loc12_;
         _loc21_ -= _loc12_;
         _loc16_ -= _loc12_ << 3;
         param7.bitb = _loc11_;
         param7.bitk = _loc16_;
         param8.avail_in = _loc14_;
         param8.total_in += _loc21_ - param8.next_in_index;
         param8.next_in_index = _loc21_;
         param7.write = _loc20_;
         return 0;
      }
      
      public function init(param1:int, param2:int, param3:Array, param4:int, param5:Array, param6:int, param7:ZStream) : void
      {
         mode = 0;
         lbits = param1;
         dbits = param2;
         ltree = param3;
         ltree_index = param4;
         dtree = param5;
         dtree_index = param6;
         tree = null;
      }
      
      internal function proc(param1:InfBlocks, param2:ZStream, param3:int) : int
      {
         var _loc9_:int = 0;
         var _loc11_:* = null;
         var _loc14_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:* = 0;
         var _loc10_:int = 0;
         var _loc13_:int = 0;
         _loc13_ = param2.next_in_index;
         _loc7_ = param2.avail_in;
         _loc6_ = param1.bitb;
         _loc10_ = param1.bitk;
         _loc12_ = param1.write;
         _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
         while(true)
         {
            switch(mode)
            {
               case 0:
                  if(_loc8_ >= 258 && _loc7_ >= 10)
                  {
                     param1.bitb = _loc6_;
                     param1.bitk = _loc10_;
                     param2.avail_in = _loc7_;
                     param2.total_in += _loc13_ - param2.next_in_index;
                     param2.next_in_index = _loc13_;
                     param1.write = _loc12_;
                     param3 = inflate_fast(lbits,dbits,ltree,ltree_index,dtree,dtree_index,param1,param2);
                     _loc13_ = param2.next_in_index;
                     _loc7_ = param2.avail_in;
                     _loc6_ = param1.bitb;
                     _loc10_ = param1.bitk;
                     _loc12_ = param1.write;
                     _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                     if(param3 != 0)
                     {
                        mode = param3 == 1 ? 7 : 9;
                        continue;
                     }
                  }
                  need = lbits;
                  tree = ltree;
                  tree_index = ltree_index;
                  mode = 1;
               case 1:
                  _loc9_ = need;
                  while(_loc10_ < _loc9_)
                  {
                     if(_loc7_ == 0)
                     {
                        param1.bitb = _loc6_;
                        param1.bitk = _loc10_;
                        param2.avail_in = _loc7_;
                        param2.total_in += _loc13_ - param2.next_in_index;
                        param2.next_in_index = _loc13_;
                        param1.write = _loc12_;
                        return param1.inflate_flush(param2,param3);
                     }
                     param3 = 0;
                     _loc7_--;
                     _loc6_ |= (param2.next_in[_loc13_++] & 0xFF) << _loc10_;
                     _loc10_ += 8;
                  }
                  _loc14_ = (tree_index + (_loc6_ & inflate_mask[_loc9_])) * 3;
                  _loc6_ >>>= tree[_loc14_ + 1];
                  _loc10_ -= tree[_loc14_ + 1];
                  _loc5_ = int(tree[_loc14_]);
                  if(_loc5_ == 0)
                  {
                     lit = tree[_loc14_ + 2];
                     mode = 6;
                  }
                  else if((_loc5_ & 0x10) != 0)
                  {
                     getBits = _loc5_ & 0x0F;
                     len = tree[_loc14_ + 2];
                     mode = 2;
                  }
                  else if((_loc5_ & 0x40) == 0)
                  {
                     need = _loc5_;
                     tree_index = _loc14_ / 3 + tree[_loc14_ + 2];
                  }
                  else
                  {
                     if((_loc5_ & 0x20) == 0)
                     {
                        mode = 9;
                        param2.msg = "invalid literal/length code";
                        param3 = -3;
                        param1.bitb = _loc6_;
                        param1.bitk = _loc10_;
                        param2.avail_in = _loc7_;
                        param2.total_in += _loc13_ - param2.next_in_index;
                        param2.next_in_index = _loc13_;
                        param1.write = _loc12_;
                        return param1.inflate_flush(param2,param3);
                     }
                     mode = 7;
                  }
                  break;
               case 2:
                  _loc9_ = getBits;
                  while(_loc10_ < _loc9_)
                  {
                     if(_loc7_ == 0)
                     {
                        param1.bitb = _loc6_;
                        param1.bitk = _loc10_;
                        param2.avail_in = _loc7_;
                        param2.total_in += _loc13_ - param2.next_in_index;
                        param2.next_in_index = _loc13_;
                        param1.write = _loc12_;
                        return param1.inflate_flush(param2,param3);
                     }
                     param3 = 0;
                     _loc7_--;
                     _loc6_ |= (param2.next_in[_loc13_++] & 0xFF) << _loc10_;
                     _loc10_ += 8;
                  }
                  len += _loc6_ & inflate_mask[_loc9_];
                  _loc6_ >>= _loc9_;
                  _loc10_ -= _loc9_;
                  need = dbits;
                  tree = dtree;
                  tree_index = dtree_index;
                  mode = 3;
               case 3:
                  _loc9_ = need;
                  while(_loc10_ < _loc9_)
                  {
                     if(_loc7_ == 0)
                     {
                        param1.bitb = _loc6_;
                        param1.bitk = _loc10_;
                        param2.avail_in = _loc7_;
                        param2.total_in += _loc13_ - param2.next_in_index;
                        param2.next_in_index = _loc13_;
                        param1.write = _loc12_;
                        return param1.inflate_flush(param2,param3);
                     }
                     param3 = 0;
                     _loc7_--;
                     _loc6_ |= (param2.next_in[_loc13_++] & 0xFF) << _loc10_;
                     _loc10_ += 8;
                  }
                  _loc14_ = (tree_index + (_loc6_ & inflate_mask[_loc9_])) * 3;
                  break;
               case 4:
                  _loc9_ = getBits;
                  while(_loc10_ < _loc9_)
                  {
                     if(_loc7_ == 0)
                     {
                        param1.bitb = _loc6_;
                        param1.bitk = _loc10_;
                        param2.avail_in = _loc7_;
                        param2.total_in += _loc13_ - param2.next_in_index;
                        param2.next_in_index = _loc13_;
                        param1.write = _loc12_;
                        return param1.inflate_flush(param2,param3);
                     }
                     param3 = 0;
                     _loc7_--;
                     _loc6_ |= (param2.next_in[_loc13_++] & 0xFF) << _loc10_;
                     _loc10_ += 8;
                  }
                  dist += _loc6_ & inflate_mask[_loc9_];
                  _loc6_ >>= _loc9_;
                  _loc10_ -= _loc9_;
                  mode = 5;
               case 5:
                  _loc4_ = _loc12_ - dist;
                  while(_loc4_ < 0)
                  {
                     _loc4_ += param1.end;
                  }
                  while(len != 0)
                  {
                     if(_loc8_ == 0)
                     {
                        if(_loc12_ == param1.end && param1.read != 0)
                        {
                           _loc12_ = 0;
                           _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                        }
                        if(_loc8_ == 0)
                        {
                           param1.write = _loc12_;
                           param3 = param1.inflate_flush(param2,param3);
                           _loc12_ = param1.write;
                           _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                           if(_loc12_ == param1.end && param1.read != 0)
                           {
                              _loc12_ = 0;
                              _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                           }
                           if(_loc8_ == 0)
                           {
                              param1.bitb = _loc6_;
                              param1.bitk = _loc10_;
                              param2.avail_in = _loc7_;
                              param2.total_in += _loc13_ - param2.next_in_index;
                              param2.next_in_index = _loc13_;
                              param1.write = _loc12_;
                              return param1.inflate_flush(param2,param3);
                           }
                        }
                     }
                     param1.window[_loc12_++] = param1.window[_loc4_++];
                     _loc8_--;
                     if(_loc4_ == param1.end)
                     {
                        _loc4_ = 0;
                     }
                     len--;
                  }
                  mode = 0;
                  break;
               case 6:
                  if(_loc8_ == 0)
                  {
                     if(_loc12_ == param1.end && param1.read != 0)
                     {
                        _loc12_ = 0;
                        _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                     }
                     if(_loc8_ == 0)
                     {
                        param1.write = _loc12_;
                        param3 = param1.inflate_flush(param2,param3);
                        _loc12_ = param1.write;
                        _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                        if(_loc12_ == param1.end && param1.read != 0)
                        {
                           _loc12_ = 0;
                           _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                        }
                        if(_loc8_ == 0)
                        {
                           param1.bitb = _loc6_;
                           param1.bitk = _loc10_;
                           param2.avail_in = _loc7_;
                           param2.total_in += _loc13_ - param2.next_in_index;
                           param2.next_in_index = _loc13_;
                           param1.write = _loc12_;
                           return param1.inflate_flush(param2,param3);
                        }
                     }
                  }
                  param3 = 0;
                  param1.window[_loc12_++] = lit;
                  _loc8_--;
                  mode = 0;
                  break;
               case 7:
                  if(_loc10_ > 7)
                  {
                     _loc10_ -= 8;
                     _loc7_++;
                     _loc13_--;
                  }
                  param1.write = _loc12_;
                  param3 = param1.inflate_flush(param2,param3);
                  _loc12_ = param1.write;
                  _loc8_ = _loc12_ < param1.read ? param1.read - _loc12_ - 1 : param1.end - _loc12_;
                  if(param1.read != param1.write)
                  {
                     param1.bitb = _loc6_;
                     param1.bitk = _loc10_;
                     param2.avail_in = _loc7_;
                     param2.total_in += _loc13_ - param2.next_in_index;
                     param2.next_in_index = _loc13_;
                     param1.write = _loc12_;
                     return param1.inflate_flush(param2,param3);
                  }
                  mode = 8;
               case 8:
                  param3 = 1;
                  param1.bitb = _loc6_;
                  param1.bitk = _loc10_;
                  param2.avail_in = _loc7_;
                  param2.total_in += _loc13_ - param2.next_in_index;
                  param2.next_in_index = _loc13_;
                  param1.write = _loc12_;
                  return param1.inflate_flush(param2,param3);
               case 9:
                  param3 = -3;
                  param1.bitb = _loc6_;
                  param1.bitk = _loc10_;
                  param2.avail_in = _loc7_;
                  param2.total_in += _loc13_ - param2.next_in_index;
                  param2.next_in_index = _loc13_;
                  param1.write = _loc12_;
                  return param1.inflate_flush(param2,param3);
               default:
                  param3 = -2;
                  param1.bitb = _loc6_;
                  param1.bitk = _loc10_;
                  param2.avail_in = _loc7_;
                  param2.total_in += _loc13_ - param2.next_in_index;
                  param2.next_in_index = _loc13_;
                  param1.write = _loc12_;
                  return param1.inflate_flush(param2,param3);
            }
            _loc6_ >>= tree[_loc14_ + 1];
            _loc10_ -= tree[_loc14_ + 1];
            _loc5_ = int(tree[_loc14_]);
            if((_loc5_ & 0x10) != 0)
            {
               getBits = _loc5_ & 0x0F;
               dist = tree[_loc14_ + 2];
               mode = 4;
            }
            else
            {
               if((_loc5_ & 0x40) != 0)
               {
                  break;
               }
               need = _loc5_;
               tree_index = _loc14_ / 3 + tree[_loc14_ + 2];
            }
         }
         mode = 9;
         param2.msg = "invalid distance code";
         param3 = -3;
         param1.bitb = _loc6_;
         param1.bitk = _loc10_;
         param2.avail_in = _loc7_;
         param2.total_in += _loc13_ - param2.next_in_index;
         param2.next_in_index = _loc13_;
         param1.write = _loc12_;
         return param1.inflate_flush(param2,param3);
      }
   }
}

