package com.wirelust.as3zlib
{
   import com.wirelust.util.Cast;
   import flash.utils.ByteArray;
   
   public class Deflate
   {
      private static var MAX_MEM_LEVEL:int = 9;
      
      private static var Z_DEFAULT_COMPRESSION:int = -1;
      
      private static var MAX_WBITS:int = 15;
      
      private static var DEF_MEM_LEVEL:int = 8;
      
      private static var STORED:int = 0;
      
      private static var FAST:int = 1;
      
      private static var SLOW:int = 2;
      
      private static var NeedMore:int = 0;
      
      private static var BlockDone:int = 1;
      
      private static const FinishStarted:int = 2;
      
      private static const FinishDone:int = 3;
      
      private static const PRESET_DICT:int = 32;
      
      private static const Z_FILTERED:int = 1;
      
      private static const Z_HUFFMAN_ONLY:int = 2;
      
      private static const Z_DEFAULT_STRATEGY:int = 0;
      
      private static const Z_NO_FLUSH:int = 0;
      
      private static const Z_PARTIAL_FLUSH:int = 1;
      
      private static const Z_SYNC_FLUSH:int = 2;
      
      private static const Z_FULL_FLUSH:int = 3;
      
      private static const Z_FINISH:int = 4;
      
      private static const Z_OK:int = 0;
      
      private static const Z_STREAM_END:int = 1;
      
      private static const Z_NEED_DICT:int = 2;
      
      private static const Z_ERRNO:int = -1;
      
      private static const Z_STREAM_ERROR:int = -2;
      
      private static const Z_DATA_ERROR:int = -3;
      
      private static const Z_MEM_ERROR:int = -4;
      
      private static const Z_BUF_ERROR:int = -5;
      
      private static const Z_VERSION_ERROR:int = -6;
      
      private static const INIT_STATE:int = 42;
      
      private static const BUSY_STATE:int = 113;
      
      private static const FINISH_STATE:int = 666;
      
      private static var Z_DEFLATED:int = 8;
      
      private static const STORED_BLOCK:int = 0;
      
      private static const STATIC_TREES:int = 1;
      
      private static const DYN_TREES:int = 2;
      
      private static const Z_BINARY:int = 0;
      
      private static const Z_ASCII:int = 1;
      
      private static const Z_UNKNOWN:int = 2;
      
      private static const Buf_size:int = 16;
      
      private static const REP_3_6:int = 16;
      
      private static const REPZ_3_10:int = 17;
      
      private static const REPZ_11_138:int = 18;
      
      private static const MIN_MATCH:int = 3;
      
      private static const MAX_MATCH:int = 258;
      
      private static const MIN_LOOKAHEAD:int = 262;
      
      private static const MAX_BITS:int = 15;
      
      private static const D_CODES:int = 30;
      
      private static const BL_CODES:int = 19;
      
      private static const LENGTH_CODES:int = 29;
      
      private static const LITERALS:int = 256;
      
      private static const L_CODES:int = 286;
      
      private static const HEAP_SIZE:int = 573;
      
      private static const END_BLOCK:int = 256;
      
      private static var config_table:Array = new Array(new DeflateConfig(0,0,0,0,STORED),new DeflateConfig(4,4,8,4,FAST),new DeflateConfig(4,5,16,8,FAST),new DeflateConfig(4,6,32,32,FAST),new DeflateConfig(4,4,16,16,SLOW),new DeflateConfig(8,16,32,32,SLOW),new DeflateConfig(8,16,128,128,SLOW),new DeflateConfig(8,32,128,256,SLOW),new DeflateConfig(32,128,258,1024,SLOW),new DeflateConfig(32,258,258,4096,SLOW));
      
      private var z_errmsg:Array = new Array("need dictionary","stream end","","file error","stream error","data error","insufficient memory","buffer error","incompatible version","");
      
      public var strm:ZStream;
      
      public var status:int;
      
      public var pending_buf:ByteArray;
      
      public var pending_buf_size:int;
      
      public var pending_out:int;
      
      public var pending:int;
      
      public var noheader:int;
      
      public var data_type:uint;
      
      public var method:uint;
      
      public var last_flush:int;
      
      public var w_size:int;
      
      public var w_bits:int;
      
      public var w_mask:int;
      
      public var window:ByteArray;
      
      public var window_size:int;
      
      public var prev:Array;
      
      public var head:Array;
      
      public var ins_h:int;
      
      public var hash_size:int;
      
      public var hash_bits:int;
      
      public var hash_mask:int;
      
      public var hash_shift:int;
      
      public var block_start:int;
      
      public var match_length:int;
      
      public var prev_match:int;
      
      public var match_available:int;
      
      public var strstart:int;
      
      public var match_start:int;
      
      public var lookahead:int;
      
      public var prev_length:int;
      
      public var max_chain_length:int;
      
      public var max_lazy_match:int;
      
      public var level:int;
      
      public var strategy:int;
      
      public var good_match:int;
      
      public var nice_match:int;
      
      internal var dyn_ltree:Array;
      
      internal var dyn_dtree:Array;
      
      internal var bl_tree:Array;
      
      internal var l_desc:Tree = new Tree();
      
      internal var d_desc:Tree = new Tree();
      
      internal var bl_desc:Tree = new Tree();
      
      internal var bl_count:Array = [];
      
      internal var heap:Array = [];
      
      internal var heap_len:int;
      
      internal var heap_max:int;
      
      internal var depth:Array = [];
      
      internal var l_buf:int;
      
      internal var lit_bufsize:int;
      
      internal var last_lit:int;
      
      internal var d_buf:int;
      
      internal var opt_len:int;
      
      internal var static_len:int;
      
      internal var matches:int;
      
      internal var last_eob_len:int;
      
      internal var bi_buf:Number;
      
      internal var bi_valid:int;
      
      public function Deflate()
      {
         super();
         dyn_ltree = [];
         dyn_dtree = [];
         bl_tree = [];
      }
      
      internal static function smaller(param1:Array, param2:int, param3:int, param4:Array) : Boolean
      {
         var _loc6_:Number = Number(param1[param2 * 2]);
         var _loc5_:Number = Number(param1[param3 * 2]);
         return _loc6_ < _loc5_ || _loc6_ == _loc5_ && param4[param2] <= param4[param3];
      }
      
      internal function lm_init() : void
      {
         var _loc1_:int = 0;
         window_size = 2 * w_size;
         head[hash_size - 1] = 0;
         _loc1_ = 0;
         while(_loc1_ < hash_size - 1)
         {
            head[_loc1_] = 0;
            _loc1_++;
         }
         max_lazy_match = Deflate.config_table[level].max_lazy;
         good_match = Deflate.config_table[level].good_length;
         nice_match = Deflate.config_table[level].nice_length;
         max_chain_length = Deflate.config_table[level].max_chain;
         strstart = 0;
         block_start = 0;
         lookahead = 0;
         match_length = prev_length = 3 - 1;
         match_available = 0;
         ins_h = 0;
      }
      
      internal function tr_init() : void
      {
         l_desc.dyn_tree = dyn_ltree;
         l_desc.stat_desc = StaticTree.static_l_desc;
         d_desc.dyn_tree = dyn_dtree;
         d_desc.stat_desc = StaticTree.static_d_desc;
         bl_desc.dyn_tree = bl_tree;
         bl_desc.stat_desc = StaticTree.static_bl_desc;
         bi_buf = 0;
         bi_valid = 0;
         last_eob_len = 8;
         init_block();
      }
      
      internal function init_block() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 286)
         {
            dyn_ltree[_loc1_ * 2] = 0;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 30)
         {
            dyn_dtree[_loc1_ * 2] = 0;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 19)
         {
            bl_tree[_loc1_ * 2] = 0;
            _loc1_++;
         }
         dyn_ltree[256 * 2] = 1;
         opt_len = static_len = 0;
         last_lit = matches = 0;
      }
      
      internal function pqdownheap(param1:Array, param2:int) : void
      {
         var _loc3_:int = int(heap[param2]);
         var _loc4_:* = param2 << 1;
         while(_loc4_ <= heap_len)
         {
            if(_loc4_ < heap_len && smaller(param1,heap[_loc4_ + 1],heap[_loc4_],depth))
            {
               _loc4_++;
            }
            if(smaller(param1,_loc3_,heap[_loc4_],depth))
            {
               break;
            }
            heap[param2] = heap[_loc4_];
            param2 = _loc4_;
            _loc4_ <<= 1;
         }
         heap[param2] = _loc3_;
      }
      
      internal function scan_tree(param1:Array, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc9_:* = 0;
         var _loc7_:* = -1;
         var _loc4_:int = int(param1[1]);
         var _loc3_:int = 0;
         var _loc6_:int = 7;
         var _loc8_:int = 4;
         if(_loc4_ == 0)
         {
            _loc6_ = 138;
            _loc8_ = 3;
         }
         param1[(param2 + 1) * 2 + 1] = 65535;
         _loc5_ = 0;
         while(_loc5_ <= param2)
         {
            _loc9_ = _loc4_;
            _loc4_ = int(param1[(_loc5_ + 1) * 2 + 1]);
            _loc3_++;
            if(!(_loc3_ < _loc6_ && _loc9_ == _loc4_))
            {
               if(_loc3_ < _loc8_)
               {
                  var _loc10_:* = _loc9_ * 2;
                  var _loc11_:* = bl_tree[_loc10_] + _loc3_;
                  bl_tree[_loc10_] = _loc11_;
               }
               else if(_loc9_ != 0)
               {
                  if(_loc9_ != _loc7_)
                  {
                     bl_tree[_loc9_ * 2]++;
                  }
                  bl_tree[16 * 2]++;
               }
               else if(_loc3_ <= 10)
               {
                  bl_tree[17 * 2]++;
               }
               else
               {
                  bl_tree[18 * 2]++;
               }
               _loc3_ = 0;
               _loc7_ = _loc9_;
               if(_loc4_ == 0)
               {
                  _loc6_ = 138;
                  _loc8_ = 3;
               }
               else if(_loc9_ == _loc4_)
               {
                  _loc6_ = 6;
                  _loc8_ = 3;
               }
               else
               {
                  _loc6_ = 7;
                  _loc8_ = 4;
               }
            }
            _loc5_++;
         }
      }
      
      public function build_bl_tree() : int
      {
         var _loc1_:int = 0;
         scan_tree(dyn_ltree,l_desc.max_code);
         scan_tree(dyn_dtree,d_desc.max_code);
         bl_desc.build_tree(this);
         _loc1_ = 19 - 1;
         while(_loc1_ >= 3)
         {
            if(bl_tree[Tree.bl_order[_loc1_] * 2 + 1] != 0)
            {
               break;
            }
            _loc1_--;
         }
         opt_len += 3 * (_loc1_ + 1) + 5 + 5 + 4;
         return _loc1_;
      }
      
      public function send_all_trees(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         send_bits(param1 - 257,5);
         send_bits(param2 - 1,5);
         send_bits(param3 - 4,4);
         _loc4_ = 0;
         while(_loc4_ < param3)
         {
            send_bits(bl_tree[Tree.bl_order[_loc4_] * 2 + 1],3);
            _loc4_++;
         }
         send_tree(dyn_ltree,param1 - 1);
         send_tree(dyn_dtree,param2 - 1);
      }
      
      public function send_tree(param1:Array, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc9_:* = 0;
         var _loc7_:* = -1;
         var _loc4_:int = int(param1[1]);
         var _loc3_:int = 0;
         var _loc6_:int = 7;
         var _loc8_:int = 4;
         if(_loc4_ == 0)
         {
            _loc6_ = 138;
            _loc8_ = 3;
         }
         _loc5_ = 0;
         while(_loc5_ <= param2)
         {
            _loc9_ = _loc4_;
            _loc4_ = int(param1[(_loc5_ + 1) * 2 + 1]);
            _loc3_++;
            if(!(_loc3_ < _loc6_ && _loc9_ == _loc4_))
            {
               if(_loc3_ < _loc8_)
               {
                  do
                  {
                     send_code(_loc9_,bl_tree);
                     _loc3_--;
                  }
                  while(_loc3_ != 0);
                  
               }
               else if(_loc9_ != 0)
               {
                  if(_loc9_ != _loc7_)
                  {
                     send_code(_loc9_,bl_tree);
                     _loc3_--;
                  }
                  send_code(16,bl_tree);
                  send_bits(_loc3_ - 3,2);
               }
               else if(_loc3_ <= 10)
               {
                  send_code(17,bl_tree);
                  send_bits(_loc3_ - 3,3);
               }
               else
               {
                  send_code(18,bl_tree);
                  send_bits(_loc3_ - 11,7);
               }
               _loc3_ = 0;
               _loc7_ = _loc9_;
               if(_loc4_ == 0)
               {
                  _loc6_ = 138;
                  _loc8_ = 3;
               }
               else if(_loc9_ == _loc4_)
               {
                  _loc6_ = 6;
                  _loc8_ = 3;
               }
               else
               {
                  _loc6_ = 7;
                  _loc8_ = 4;
               }
            }
            _loc5_++;
         }
      }
      
      final public function put_byte(param1:ByteArray, param2:int, param3:int) : void
      {
         System.byteArrayCopy(param1,param2,pending_buf,pending,param3);
         pending += param3;
      }
      
      public function put_byte_withInt(param1:int) : void
      {
         pending_buf.writeByte(param1);
         pending++;
      }
      
      public function put_short(param1:int) : void
      {
         this.put_byte_withInt(param1);
         this.put_byte_withInt(param1 >>> 8);
      }
      
      final public function putShortMSB(param1:int) : void
      {
         this.put_byte_withInt(param1 >> 8);
         this.put_byte_withInt(param1 & 0xFF);
      }
      
      final public function send_code(param1:int, param2:Array) : void
      {
         var _loc3_:int = param1 * 2;
         send_bits(param2[_loc3_] & 0xFFFF,param2[_loc3_ + 1] & 0xFFFF);
      }
      
      public function send_bits(param1:int, param2:int) : void
      {
         var _loc3_:* = 0;
         var _loc4_:* = param2;
         if(bi_valid > 16 - _loc4_)
         {
            _loc3_ = param1;
            bi_buf |= _loc3_ << bi_valid & 0xFFFF;
            put_short(bi_buf);
            bi_buf = _loc3_ >>> 16 - bi_valid;
            bi_buf = Cast.toShort(_loc3_ >>> 16 - bi_valid);
            bi_valid += _loc4_ - 16;
         }
         else
         {
            bi_buf |= param1 << bi_valid & 0xFFFF;
            bi_valid += _loc4_;
         }
      }
      
      public function _tr_align() : void
      {
         send_bits(1 << 1,3);
         send_code(256,StaticTree.static_ltree);
         bi_flush();
         if(1 + last_eob_len + 10 - bi_valid < 9)
         {
            send_bits(1 << 1,3);
            send_code(256,StaticTree.static_ltree);
            bi_flush();
         }
         last_eob_len = 7;
      }
      
      public function _tr_tally(param1:int, param2:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         pending_buf[d_buf + last_lit * 2] = Cast.toByte(param1 >>> 8);
         pending_buf[d_buf + last_lit * 2 + 1] = Cast.toByte(param1);
         pending_buf[l_buf + last_lit] = param2;
         last_lit++;
         if(param1 == 0)
         {
            dyn_ltree[param2 * 2]++;
         }
         else
         {
            matches++;
            param1--;
            dyn_ltree[(Tree._length_code[param2] + 256 + 1) * 2]++;
            dyn_dtree[Tree.d_code(param1) * 2]++;
         }
         if((last_lit & 1) == 0 && level > 2)
         {
            _loc4_ = last_lit * 8;
            _loc5_ = strstart - block_start;
            _loc3_ = 0;
            while(_loc3_ < 30)
            {
               _loc4_ += int(dyn_dtree[_loc3_ * 2]) * (5 + Tree.extra_dbits[_loc3_]);
               _loc3_++;
            }
            _loc4_ >>>= 3;
            if(matches < last_lit / 2 && _loc4_ < _loc5_ / 2)
            {
               return true;
            }
         }
         return last_lit == lit_bufsize - 1;
      }
      
      public function compress_block(param1:Array, param2:Array) : void
      {
         var _loc7_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         if(last_lit != 0)
         {
            do
            {
               _loc7_ = pending_buf[d_buf + _loc6_ * 2] << 8 & 0xFF00 | pending_buf[d_buf + _loc6_ * 2 + 1] & 0xFF;
               _loc4_ = pending_buf[l_buf + _loc6_] & 0xFF;
               _loc6_++;
               if(_loc7_ == 0)
               {
                  send_code(_loc4_,param1);
               }
               else
               {
                  _loc5_ = int(Tree._length_code[_loc4_]);
                  send_code(_loc5_ + 256 + 1,param1);
                  _loc3_ = int(Tree.extra_lbits[_loc5_]);
                  if(_loc3_ != 0)
                  {
                     _loc4_ -= Tree.base_length[_loc5_];
                     send_bits(_loc4_,_loc3_);
                  }
                  _loc7_--;
                  _loc5_ = Tree.d_code(_loc7_);
                  send_code(_loc5_,param2);
                  _loc3_ = int(Tree.extra_dbits[_loc5_]);
                  if(_loc3_ != 0)
                  {
                     _loc7_ -= Tree.base_dist[_loc5_];
                     send_bits(_loc7_,_loc3_);
                  }
               }
            }
            while(_loc6_ < last_lit);
            
         }
         send_code(256,param1);
         last_eob_len = param1[513];
      }
      
      internal function set_data_type() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc3_ < 7)
         {
            _loc2_ += dyn_ltree[_loc3_ * 2];
            _loc3_++;
         }
         while(_loc3_ < 128)
         {
            _loc1_ += dyn_ltree[_loc3_ * 2];
            _loc3_++;
         }
         while(_loc3_ < 256)
         {
            _loc2_ += dyn_ltree[_loc3_ * 2];
            _loc3_++;
         }
         data_type = _loc2_ > _loc1_ >>> 2 ? 0 : 1;
      }
      
      public function bi_flush() : void
      {
         if(bi_valid == 16)
         {
            put_short(bi_buf);
            bi_buf = 0;
            bi_valid = 0;
         }
         else if(bi_valid >= 8)
         {
            this.put_byte_withInt(bi_buf);
            bi_buf >>>= 8;
            bi_valid -= 8;
         }
      }
      
      public function bi_windup() : void
      {
         if(bi_valid > 8)
         {
            put_short(bi_buf);
         }
         else if(bi_valid > 0)
         {
            this.put_byte_withInt(bi_buf);
         }
         bi_buf = 0;
         bi_valid = 0;
      }
      
      internal function copy_block(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc4_:int = 0;
         bi_windup();
         last_eob_len = 8;
         if(param3)
         {
            put_short(param2);
            put_short(~param2 & 0xFFFF);
         }
         put_byte(window,param1,param2);
      }
      
      internal function flush_block_only(param1:Boolean) : void
      {
         _tr_flush_block(block_start >= 0 ? block_start : -1,strstart - block_start,param1);
         block_start = strstart;
         strm.flush_pending();
      }
      
      public function deflate_stored(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(_loc2_ > pending_buf_size - 5)
         {
            _loc2_ = pending_buf_size - 5;
         }
         while(true)
         {
            if(lookahead <= 1)
            {
               fill_window();
               if(lookahead == 0 && param1 == 0)
               {
                  break;
               }
               if(lookahead == 0)
               {
                  flush_block_only(param1 == 4);
                  if(strm.avail_out == 0)
                  {
                     return param1 == 4 ? 2 : NeedMore;
                  }
                  return param1 == 4 ? 3 : BlockDone;
               }
            }
            strstart += lookahead;
            lookahead = 0;
            _loc3_ = block_start + _loc2_;
            if(strstart == 0 || strstart >= _loc3_)
            {
               lookahead = strstart - _loc3_;
               strstart = _loc3_;
               flush_block_only(false);
               if(strm.avail_out == 0)
               {
                  return NeedMore;
               }
            }
            if(strstart - block_start >= w_size - 262)
            {
               flush_block_only(false);
               if(strm.avail_out == 0)
               {
                  return NeedMore;
               }
            }
         }
         return NeedMore;
      }
      
      public function _tr_stored_block(param1:int, param2:int, param3:Boolean) : void
      {
         send_bits((0 << 1) + (param3 ? 1 : 0),3);
         copy_block(param1,param2,true);
      }
      
      internal function _tr_flush_block(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         var _loc4_:int = 0;
         if(level > 0)
         {
            if(data_type == 2)
            {
               set_data_type();
            }
            l_desc.build_tree(this);
            d_desc.build_tree(this);
            _loc4_ = build_bl_tree();
            _loc6_ = opt_len + 3 + 7 >>> 3;
            _loc5_ = static_len + 3 + 7 >>> 3;
            if(_loc5_ <= _loc6_)
            {
               _loc6_ = _loc5_;
            }
         }
         else
         {
            _loc6_ = _loc5_ = param2 + 5;
         }
         if(param2 + 4 <= _loc6_ && param1 != -1)
         {
            _tr_stored_block(param1,param2,param3);
         }
         else if(_loc5_ == _loc6_)
         {
            send_bits((1 << 1) + (param3 ? 1 : 0),3);
            compress_block(StaticTree.static_ltree,StaticTree.static_dtree);
         }
         else
         {
            send_bits((2 << 1) + (param3 ? 1 : 0),3);
            send_all_trees(l_desc.max_code + 1,d_desc.max_code + 1,_loc4_ + 1);
            compress_block(dyn_ltree,dyn_dtree);
         }
         init_block();
         if(param3)
         {
            bi_windup();
         }
      }
      
      internal function fill_window() : void
      {
         var _loc4_:* = 0;
         var _loc3_:int = 0;
         var _loc2_:* = 0;
         var _loc1_:int = 0;
         while(true)
         {
            _loc1_ = window_size - lookahead - strstart;
            if(_loc1_ == 0 && strstart == 0 && lookahead == 0)
            {
               _loc1_ = w_size;
            }
            else if(_loc1_ == -1)
            {
               _loc1_--;
            }
            else if(strstart >= w_size + w_size - 262)
            {
               System.byteArrayCopy(window,w_size,window,0,w_size);
               match_start -= w_size;
               strstart -= w_size;
               block_start -= w_size;
               _loc3_ = hash_size;
               _loc2_ = _loc3_;
               do
               {
                  _loc2_--;
                  _loc4_ = head[_loc2_] & 0xFFFF;
                  head[_loc2_] = _loc4_ >= w_size ? Cast.toShort(_loc4_ - w_size) : 0;
                  _loc3_--;
               }
               while(_loc3_ != 0);
               
               _loc3_ = w_size;
               _loc2_ = _loc3_;
               do
               {
                  _loc2_--;
                  _loc4_ = prev[_loc2_] & 0xFFFF;
                  prev[_loc2_] = _loc4_ >= w_size ? Cast.toShort(_loc4_ - w_size) : 0;
                  _loc3_--;
               }
               while(_loc3_ != 0);
               
               _loc1_ += w_size;
            }
            if(strm.avail_in == 0)
            {
               break;
            }
            _loc3_ = strm.read_buf(window,strstart + lookahead,_loc1_);
            lookahead += _loc3_;
            if(lookahead >= 3)
            {
               ins_h = window[strstart] & 0xFF;
               ins_h = (ins_h << hash_shift ^ window[strstart + 1] & 0xFF) & hash_mask;
            }
            if(!(lookahead < 262 && strm.avail_in != 0))
            {
               return;
            }
         }
      }
      
      public function deflate_fast(param1:int) : int
      {
         var _loc2_:Boolean = false;
         var _loc3_:* = 0;
         while(true)
         {
            if(lookahead < 262)
            {
               fill_window();
               if(lookahead < 262 && param1 == 0)
               {
                  break;
               }
               if(lookahead == 0)
               {
                  flush_block_only(param1 == 4);
                  if(strm.avail_out == 0)
                  {
                     if(param1 == 4)
                     {
                        return 2;
                     }
                     return NeedMore;
                  }
                  return param1 == 4 ? 3 : BlockDone;
               }
            }
            if(lookahead >= 3)
            {
               ins_h = (ins_h << hash_shift ^ window[strstart + (3 - 1)] & 0xFF) & hash_mask;
               _loc3_ = int(head[ins_h]);
               prev[strstart & w_mask] = head[ins_h];
               head[ins_h] = Cast.toShort(strstart);
            }
            if(_loc3_ != 0 && strstart - _loc3_ <= w_size - 262)
            {
               if(strategy != 2)
               {
                  match_length = longest_match(_loc3_);
               }
            }
            if(match_length >= 3)
            {
               _loc2_ = _tr_tally(strstart - match_start,match_length - 3);
               lookahead -= match_length;
               if(match_length <= max_lazy_match && lookahead >= 3)
               {
                  match_length--;
                  do
                  {
                     strstart++;
                     ins_h = (ins_h << hash_shift ^ window[strstart + (3 - 1)] & 0xFF) & hash_mask;
                     _loc3_ = head[ins_h] & 0xFFFF;
                     prev[strstart & w_mask] = head[ins_h];
                     head[ins_h] = Cast.toShort(strstart);
                  }
                  while(--match_length != 0);
                  
                  strstart++;
               }
               else
               {
                  strstart += match_length;
                  match_length = 0;
                  ins_h = window[strstart];
                  ins_h = (ins_h << hash_shift ^ window[strstart + 1] & 0xFF) & hash_mask;
               }
            }
            else
            {
               _loc2_ = _tr_tally(0,window[strstart] & 0xFF);
               lookahead--;
               strstart++;
            }
            if(_loc2_)
            {
               flush_block_only(false);
               if(strm.avail_out == 0)
               {
                  return NeedMore;
               }
            }
         }
         return NeedMore;
      }
      
      public function deflate_slow(param1:int) : int
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         while(true)
         {
            if(lookahead < 262)
            {
               fill_window();
               if(lookahead < 262 && param1 == 0)
               {
                  break;
               }
               if(lookahead == 0)
               {
                  if(match_available != 0)
                  {
                     _loc2_ = _tr_tally(0,window[strstart - 1] & 0xFF);
                     match_available = 0;
                  }
                  flush_block_only(param1 == 4);
                  if(strm.avail_out == 0)
                  {
                     if(param1 == 4)
                     {
                        return 2;
                     }
                     return NeedMore;
                  }
                  return param1 == 4 ? 3 : BlockDone;
               }
            }
            if(lookahead >= 3)
            {
               ins_h = (ins_h << hash_shift ^ window[strstart + (3 - 1)] & 0xFF) & hash_mask;
               _loc4_ = head[ins_h] & 0xFFFF;
               prev[strstart & w_mask] = head[ins_h];
               head[ins_h] = Cast.toShort(strstart);
            }
            prev_length = match_length;
            prev_match = match_start;
            match_length = 3 - 1;
            if(_loc4_ != 0 && prev_length < max_lazy_match && (strstart - _loc4_ & 0xFFFF) <= w_size - 262)
            {
               if(strategy != 2)
               {
                  match_length = longest_match(_loc4_);
               }
               if(match_length <= 5 && (strategy == 1 || match_length == 3 && strstart - match_start > 4096))
               {
                  match_length = 3 - 1;
               }
            }
            if(prev_length >= 3 && match_length <= prev_length)
            {
               _loc3_ = strstart + lookahead - 3;
               _loc2_ = _tr_tally(strstart - 1 - prev_match,prev_length - 3);
               lookahead -= prev_length - 1;
               prev_length -= 2;
               do
               {
                  if(++strstart <= _loc3_)
                  {
                     ins_h = (ins_h << hash_shift ^ window[strstart + (3 - 1)] & 0xFF) & hash_mask;
                     _loc4_ = head[ins_h] & 0xFFFF;
                     prev[strstart & w_mask] = head[ins_h];
                     head[ins_h] = Cast.toShort(strstart);
                  }
               }
               while(--prev_length != 0);
               
               match_available = 0;
               match_length = 3 - 1;
               strstart++;
               if(_loc2_)
               {
                  flush_block_only(false);
                  if(strm.avail_out == 0)
                  {
                     return NeedMore;
                  }
               }
            }
            else if(match_available != 0)
            {
               _loc2_ = _tr_tally(0,window[strstart - 1] & 0xFF);
               if(_loc2_)
               {
                  flush_block_only(false);
               }
               strstart++;
               lookahead--;
               if(strm.avail_out == 0)
               {
                  return NeedMore;
               }
            }
            else
            {
               match_available = 1;
               strstart++;
               lookahead--;
            }
         }
         return NeedMore;
      }
      
      internal function longest_match(param1:int) : int
      {
         var _loc11_:* = 0;
         var _loc10_:int = 0;
         var _loc9_:* = max_chain_length;
         var _loc8_:int = strstart;
         var _loc4_:* = prev_length;
         var _loc3_:int = strstart > w_size - 262 ? strstart - (w_size - 262) : 0;
         var _loc7_:int = this.nice_match;
         var _loc2_:int = w_mask;
         var _loc12_:int = strstart + 258;
         var _loc6_:uint = uint(window[_loc8_ + _loc4_ - 1]);
         var _loc5_:uint = uint(window[_loc8_ + _loc4_]);
         if(prev_length >= good_match)
         {
            _loc9_ >>= 2;
         }
         if(_loc7_ > lookahead)
         {
            _loc7_ = lookahead;
         }
         do
         {
            _loc11_ = param1;
            if(!(window[_loc11_ + _loc4_] != _loc5_ || window[_loc11_ + _loc4_ - 1] != _loc6_ || window[_loc11_] != window[_loc8_] || window[_loc11_] != window[_loc8_ + 1]))
            {
               _loc8_ += 2;
               _loc11_++;
               do
               {
                  _loc8_++;
                  _loc11_++;
               }
               while(window[_loc8_] == window[_loc11_] && window[_loc8_] == window[_loc11_] && window[_loc8_] == window[_loc11_] && window[_loc8_] == window[_loc11_] && window[_loc8_] == window[_loc11_] && window[_loc8_] == window[_loc11_] && window[_loc8_] == window[_loc11_] && window[_loc8_] == window[_loc11_] && _loc8_ < _loc12_);
               
               _loc10_ = 258 - (_loc12_ - _loc8_);
               _loc8_ = _loc12_ - 258;
               if(_loc10_ > _loc4_)
               {
                  match_start = param1;
                  _loc4_ = _loc10_;
                  if(_loc10_ >= _loc7_)
                  {
                     break;
                  }
                  _loc6_ = uint(window[_loc8_ + _loc4_ - 1]);
                  _loc5_ = uint(window[_loc8_ + _loc4_]);
               }
            }
         }
         while(param1 = prev[param1 & _loc2_] & 0xFFFF, param1 > _loc3_ && _loc9_ != 0);
         
         if(_loc4_ <= lookahead)
         {
            return _loc4_;
         }
         return lookahead;
      }
      
      public function deflateInitWithBits(param1:ZStream, param2:int, param3:int) : int
      {
         return deflateInit2(param1,param2,Z_DEFLATED,param3,DEF_MEM_LEVEL,0);
      }
      
      public function deflateInit(param1:ZStream, param2:int) : int
      {
         return deflateInitWithBits(param1,param2,MAX_WBITS);
      }
      
      public function deflateInit2(param1:ZStream, param2:int, param3:int, param4:int, param5:int, param6:int) : int
      {
         var _loc7_:int = 0;
         param1.msg = null;
         if(param2 == Z_DEFAULT_COMPRESSION)
         {
            param2 = 6;
         }
         if(param4 < 0)
         {
            _loc7_ = 1;
            param4 = -param4;
         }
         if(param5 < 1 || param5 > MAX_MEM_LEVEL || param3 != Z_DEFLATED || param4 < 9 || param4 > 15 || param2 < 0 || param2 > 9 || param6 < 0 || param6 > 2)
         {
            return -2;
         }
         param1.dstate = Deflate(this);
         this.noheader = _loc7_;
         w_bits = param4;
         w_size = 1 << w_bits;
         w_mask = w_size - 1;
         hash_bits = param5 + 7;
         hash_size = 1 << hash_bits;
         hash_mask = hash_size - 1;
         hash_shift = (hash_bits + 3 - 1) / 3;
         window = new ByteArray();
         prev = [];
         head = [];
         lit_bufsize = 1 << param5 + 6;
         pending_buf = new ByteArray();
         pending_buf_size = lit_bufsize * 4;
         d_buf = lit_bufsize / 2;
         l_buf = 3 * lit_bufsize;
         this.level = param2;
         this.strategy = param6;
         this.method = param3;
         return deflateReset(param1);
      }
      
      internal function deflateReset(param1:ZStream) : int
      {
         param1.total_in = param1.total_out = 0;
         param1.msg = null;
         param1.data_type = 2;
         pending = 0;
         pending_out = 0;
         pending_buf = new ByteArray();
         if(noheader < 0)
         {
            noheader = 0;
         }
         status = noheader != 0 ? 113 : 42;
         param1.adler = param1._adler.adler32(0,null,0,0);
         last_flush = 0;
         tr_init();
         lm_init();
         return 0;
      }
      
      internal function deflateEnd() : int
      {
         if(status != 42 && status != 113 && status != 666)
         {
            return -2;
         }
         pending_buf = null;
         head = null;
         prev = null;
         window = null;
         return status == 113 ? -3 : 0;
      }
      
      internal function deflateParams(param1:ZStream, param2:int, param3:int) : int
      {
         var _loc4_:int = 0;
         if(param2 == Z_DEFAULT_COMPRESSION)
         {
            param2 = 6;
         }
         if(param2 < 0 || param2 > 9 || param3 < 0 || param3 > 2)
         {
            return -2;
         }
         if(config_table[level].func != config_table[param2].func && param1.total_in != 0)
         {
            _loc4_ = param1.deflate(1);
         }
         if(level != param2)
         {
            level = param2;
            max_lazy_match = config_table[level].max_lazy;
            good_match = config_table[level].good_length;
            nice_match = config_table[level].nice_length;
            max_chain_length = config_table[level].max_chain;
         }
         strategy = param3;
         return _loc4_;
      }
      
      internal function deflateSetDictionary(param1:ZStream, param2:ByteArray, param3:int) : int
      {
         var _loc5_:int = 0;
         var _loc6_:* = param3;
         var _loc4_:int = 0;
         if(param2 == null || status != 42)
         {
            return -2;
         }
         param1.adler = param1._adler.adler32(param1.adler,param2,0,param3);
         if(_loc6_ < 3)
         {
            return 0;
         }
         if(_loc6_ > w_size - 262)
         {
            _loc6_ = w_size - 262;
            _loc4_ = param3 - _loc6_;
         }
         System.byteArrayCopy(param2,_loc4_,window,0,_loc6_);
         strstart = _loc6_;
         block_start = _loc6_;
         ins_h = window[0] & 0xFF;
         ins_h = (ins_h << hash_shift ^ window[1] & 0xFF) & hash_mask;
         _loc5_ = 0;
         while(_loc5_ <= _loc6_ - 3)
         {
            ins_h = (ins_h << hash_shift ^ window[_loc5_ + (3 - 1)] & 0xFF) & hash_mask;
            prev[_loc5_ & w_mask] = head[ins_h];
            head[ins_h] = Cast.toShort(_loc5_);
            _loc5_++;
         }
         return 0;
      }
      
      public function deflate(param1:ZStream, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc5_:* = 0;
         var _loc7_:* = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         if(param2 > 4 || param2 < 0)
         {
            return -2;
         }
         if(param1.next_out == null || param1.next_in == null && param1.avail_in != 0 || status == 666 && param2 != 4)
         {
            param1.msg = z_errmsg[2 - -2];
            return -2;
         }
         if(param1.avail_out == 0)
         {
            param1.msg = z_errmsg[2 - -5];
            return -5;
         }
         this.strm = param1;
         _loc3_ = last_flush;
         last_flush = param2;
         if(status == 42)
         {
            _loc5_ = Z_DEFLATED + (w_bits - 8 << 4) << 8;
            _loc7_ = (level - 1 & 0xFF) >> 1;
            if(_loc7_ > 3)
            {
               _loc7_ = 3;
            }
            _loc5_ |= _loc7_ << 6;
            if(strstart != 0)
            {
               _loc5_ |= 32;
            }
            _loc5_ += 31 - _loc5_ % 31;
            status = 113;
            putShortMSB(_loc5_);
            if(strstart != 0)
            {
               putShortMSB(param1.adler >>> 16);
               putShortMSB(param1.adler & 0xFFFF);
            }
            param1.adler = param1._adler.adler32(0,null,0,0);
         }
         if(pending != 0)
         {
            param1.flush_pending();
            if(param1.avail_out == 0)
            {
               last_flush = -1;
               return 0;
            }
         }
         else if(param1.avail_in == 0 && param2 <= _loc3_ && param2 != 4)
         {
            param1.msg = z_errmsg[2 - -5];
            return -5;
         }
         if(status == 666 && param1.avail_in != 0)
         {
            param1.msg = z_errmsg[2 - -5];
            return -5;
         }
         if(param1.avail_in != 0 || lookahead != 0 || param2 != 0 && status != 666)
         {
            _loc4_ = -1;
            switch(config_table[level].func)
            {
               case STORED:
                  _loc4_ = deflate_stored(param2);
                  break;
               case FAST:
                  _loc4_ = deflate_fast(param2);
                  break;
               case SLOW:
                  _loc4_ = deflate_slow(param2);
            }
            if(_loc4_ == 2 || _loc4_ == 3)
            {
               status = 666;
            }
            if(_loc4_ == NeedMore || _loc4_ == 2)
            {
               if(param1.avail_out == 0)
               {
                  last_flush = -1;
               }
               return 0;
            }
            if(_loc4_ == BlockDone)
            {
               if(param2 == 1)
               {
                  _tr_align();
               }
               else
               {
                  _tr_stored_block(0,0,false);
                  if(param2 == 3)
                  {
                     _loc6_ = 0;
                     while(_loc6_ < hash_size)
                     {
                        head[_loc6_] = 0;
                        _loc6_++;
                     }
                  }
               }
               param1.flush_pending();
               if(param1.avail_out == 0)
               {
                  last_flush = -1;
                  return 0;
               }
            }
         }
         if(param2 != 4)
         {
            return 0;
         }
         if(noheader != 0)
         {
            return 1;
         }
         putShortMSB(param1.adler >>> 16);
         putShortMSB(param1.adler & 0xFFFF);
         param1.flush_pending();
         noheader = -1;
         return pending != 0 ? 0 : 1;
      }
   }
}

