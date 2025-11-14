<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="playgame.aspx.cs" Inherits="Tank.Flash.playgame" %>

    <html>

    <head id="Head1" runat="server">
        <title>经典弹弹堂2怀旧-【1区】</title>
        <script type="text/javascript" src="static/js/jquery-1.7.2.min.js"></script>
        <!-- <script type="text/javascript" src="static/js/jquery.min (1).js"></script> -->
        <script type="text/javascript" src="static/js/dandantang.js"></script>
        <script type="text/javascript" src="static/js/rightClick.js"></script>
        <script type="text/javascript" src="static/js/swfobject.js"></script>
        <script type="text/javascript" src="static/js/isSafeFlash.js"></script>
        <script type="text/javascript" src="static/js/title.js"></script>
        <script src="static/js/prototype.js" type="text/javascript"></script>
        <script src="static/js/popup.js" type="text/javascript"></script>
        <link href="static/css/game.css?v=1.2" rel="stylesheet" type="text/css" />
        <script type="text/javascript">

            // top 收缩
            // $("#top_bot").click(function () {
            //     alert()
            // })

            console.log(123);
            function top_bot() {
                console.log(1234);
                // var box = document.getElementById("top")
                var box1 = document.getElementById("top")
                var box2 = document.getElementById("top_bot_t")
                box1.style.display = 'none'
                box2.style.display = 'block'
            }

            function top_bot_none() {
                var box1 = document.getElementById("top")
                var box2 = document.getElementById("top_bot_t")
                box1.style.display = 'block'
                box2.style.display = 'none'
            }


            //<!--
            var allowLeave = 2;
            var www = "";
            var name = "弹弹堂";
            var isPay = false;

            function trace() {
                alert("充值");
            }
            function setFavorite(path, titlename, allowvalue) {
                www = path;
                name = titlename;
                allowLeave = allowvalue;
            }
            function toLocation(url, msg) {
                alert(msg);
                closeWindow("1", url);
            }


            //3.1新功能
            //js与as交互
            function thisMovie(movieName) {
                if (navigator.appName.indexOf("Microsoft") != -1) {
                    return window[movieName];
                } else {
                    return document[movieName];
                }
            }

            var flashCall = false;
            function closeWindow(flag, loginUrl) {
                flashCall = true;
                if (flag == "0") {
                    top.window.opener = null;
                    top.window.open("", "_self");
                    top.window.close();
                } else if (flag == "1") {
                    //修改登陆Url
                    window.location.href = loginUrl;
                }
            }
            function setFlashCall() {
                flashCall = true;
            }

            //set Active and email
            var dailyTask = -1, dailyActivity = -1, dailyEmail = -1;
            function setDailyTask(_dailyTask) {
                dailyTask = _dailyTask;
            }
            function setDailyActivity(_dailyActivity) {
                dailyActivity = _dailyActivity;
            }
            function setDailyEmail(_dailyEmail) {
                dailyEmail = _dailyEmail;
            }

            window.onbeforeunload = function (e) {
                askUserLeave(e);
            }
            function killErrors() //杀掉所有的出错信息
            {
                return true;
            }
            function sandaFillHandler() {
                if (ibw_public.existNameSpace('sdoNewPay')) {
                    ibw_public.openWidget('sdoNewPay');
                }
            }

            function setFlashFocus() {
                //document.getElementById('7road-ddt-game').focus();
            }
            window.onerror = killErrors;

            function pushfeed(myJSONtext) {
                var data = eval('(' + myJSONtext + ')');
                //alert(myJSONtext);
                zmf.ui(
                    {
                        pub_key: data.pub_key,
                        sign_key: data.sign_key,
                        action_id: data.actId,
                        uid_to: data.userIdTo,
                        object_id: data.objectId,
                        attach_name: data.attachName,
                        attach_href: data.attachHref,
                        attach_caption: data.attachCaption,
                        attach_des: data.attachDescription,
                        media_type: data.mediaType,
                        media_img: data.mediaImage,
                        media_src: data.mediaSource,
                        actlink_text: data.actionLinkText,
                        actlink_href: data.actionLinkHref,
                        tpl_id: data.tplId,
                        suggestion: [data.itemTitle1, data.itemTitle2, data.itemTitle3]
                        //suggestion: ["suggestion1", "suggestion2", "suggestion3"]

                    })
            }

// -->
        </script>
        <style>
            #g207 {
                position: fixed !important;
                position: absolute;
                top: 0;
                /* top: expression((t=document.documentElement.scrollTop?document.documentElement.scrollTop:document.body.scrollTop)+"px"); */
                left: 0;
                width: 100%;
                height: 100%;
                background-color: #fff;
                opacity: 0.9;
                filter: alpha(opacity=90);
                display: block
            }

            #g207 p {
                opacity: 1;
                filter: none;
                font: bold 16px Verdana, Arial, sans-serif;
                text-align: center;
                margin: 20% 0
            }

            #g207 p a,
            #g207 p i {
                font-size: 12px
            }

            #g207~* {
                display: none
            }

            #top_bot {
                border: 0px solid;
                cursor: pointer;
            }

			/*温馨提示*/
				#winpop { width:270px; height:0px; position:absolute; right:0; bottom:0; margin:0; overflow:hidden; display:none; background:#fff url(/statics/images/602wxtsBox.png);z-index:999;}
				#winpop .title { line-height: 30px; font-weight:bold; font-size:12px; color: #fff; padding-left: 10px; height: 30px; text-indent: -999em; overflow: hidden; zoom: 1;}
				#winpop .con { width:100%;  font-size:12px; color: #000; overflow: hidden; zoom: 1; padding-top: 15px;}
				#silu { font-size:12px; color:#666; position:absolute; right:0; text-align:right;line-height:22px;}
				#winpop .close { position:absolute; right: 8px; top: 8px; color:#FFF; cursor:pointer; display: block; width: 17px; height: 15px; background: #fff;filter:alpha(opacity=0);-moz-opacity:0.5;-khtml-opacity: 0;opacity: 0;}
				#winpop .con span,#winpop .con b,#winpop .con em,#winpop .con i,#winpop .con a{display:block;line-height:20px; height:20px;font-style: normal;margin:5px 22px;font-weight:300;}
				#winpop .con em{color:#08c;font-weight:bold;}
				#winpop .con em strong{color:#999;font-weight:300;margin:0px 8px;}
				#winpop .con em font{font-weight:300;color:#fb7b00}
				#winpop .con i{color:#d70000;}
				#winpop .con a {width:200px; height:30px; overflow:hidden;zoom:1; background:url(/statics/images/kjfsdownbtn.png) no-repeat; margin:0px auto; text-indent:-999em; display:block;margin-top: 22px;}.menubg_fix {
				background:rgba(8, 5, 0, 0.8);
					height:25px; width:100%; 
					float:left; color:#F3E9E9; 
					line-height:25px;  
					position:fixed; 
					z-index:1000; 
					bottom:0px;
        </style>
		<noscript>
		<i id=g207>
                <p>Please enable JavaScript!<br />Bitte aktiviere JavaScript!<br />S'il vous pla&icirc;t activer
                    JavaScript!<br />Por favor,activa el JavaScript!<br /><a
                        href="http://antiblock.org/">antiblock.org</a></p>
        </i>
		</noscript>
        <script>(function (w, u) { var d = w.document, z = typeof u; function g207() { function c(c, i) { var e = d.createElement('i'), b = d.body, s = b.style, l = b.childNodes.length; if (typeof i != z) { e.setAttribute('id', i); s.margin = s.padding = 0; s.height = '100%'; l = Math.floor(Math.random() * l) + 1 } e.innerHTML = c; b.insertBefore(e, b.childNodes[l - 1]) } function g(i, t) { return !t ? d.getElementById(i) : d.getElementsByTagName(t) }; function f(v) { if (!g('g207')) { c('<p>Por favor, desabilite seu ADBLOCK!<br/>Este local tem suporte por anúncios <br/> </p>', 'g207') } }; (function () { var a = ['Adrectangle', 'PageLeaderAd', 'ad-column', 'advertising2', 'divAdBox', 'mochila-column-right-ad-300x250-1', 'searchAdSenseBox', 'ad', 'ads', 'adsense'], l = a.length, i, s = '', e; for (i = 0; i < l; i++) { if (!g(a[i])) { s += '<a id="' + a[i] + '"></a>' } } c(s); l = a.length; for (i = 0; i < l; i++) { e = g(a[i]); if (e.offsetParent == null || (w.getComputedStyle ? d.defaultView.getComputedStyle(e, null).getPropertyValue('display') : e.currentStyle.display) == 'none') { return f('#' + a[i]) } } }()); (function () { var t = g(0, 'img'), a = ['/adaffiliate_', '/adops/ad', '/adsales/ad', '/adsby.', '/adtest.', '/ajax/ads/ad', '/controller/ads/ad', '/pageads/ad', '/weather/ads/ad', '-728x90-'], i; if (typeof t[0] != z && typeof t[0].src != z) { i = new Image(); i.onload = function () { this.onload = z; this.onerror = function () { f(this.src) }; this.src = t[0].src + '#' + a.join('') }; i.src = t[0].src } }()); (function () { var o = { 'http://pagead2.googlesyndication.com/pagead/show_ads.js': 'google_ad_client', 'http://js.adscale.de/getads.js': 'adscale_slot_id', 'http://get.mirando.de/mirando.js': 'adPlaceId' }, S = g(0, 'script'), l = S.length - 1, n, r, i, v, s; d.write = null; for (i = l; i >= 0; --i) { s = S[i]; if (typeof o[s.src] != z) { n = d.createElement('script'); n.type = 'text/javascript'; n.src = s.src; v = o[s.src]; w[v] = u; r = S[0]; n.onload = n.onreadystatechange = function () { if (typeof w[v] == z && (!this.readyState || this.readyState === "loaded" || this.readyState === "complete")) { n.onload = n.onreadystatechange = null; r.parentNode.removeChild(n); w[v] = null } }; r.parentNode.insertBefore(n, r); setTimeout(function () { if (w[v] !== null) { f(n.src) } }, 2000); break } } }()) } if (d.addEventListener) { w.addEventListener('load', g207, false) } else { w.attachEvent('onload', g207) } })(window);</script>

    </head>

    <style>
        html,
        body {
            height: 100%;
        }

        body {
            margin: 0px auto;
            padding: 0px;
            background-image: url(http://s1314.ddt.1322game.com/images/bg/4.jpg);
            background-repeat: no-repeat;
            background-position: center center;
            overflow: auto;
            text-align: center;
        }

        *,
        html,
        body,
        embed {
            cursor: url('static/images/cursors/default.cur'), default;
        }

        a:hover {
            cursor: url('static/images/cursors/link.cur'), pointer;
        }

        input {
            cursor: url('static/images/cursors/input.cur'), text;
        }
    </style>
    <div id="top_bot_t" onclick="top_bot_none()"
        style="padding: 6px; border: 0px solid;position: fixed;right: 0;top: 0;z-index: 9999;background-color: #fff;display: none;">
        <!-- <em class="icon16 tarrow_16_gray"></em> -->
        <em class="icon16 barrow_16_gray"></em>
    </div>
    <div id="top" data-height="34">
        <div id="top_bar" class="top_bar">
		<!-- <a target="_blank" class="logo" title="4399网页游戏" href="http://web.4399.com/">4399网页游戏</a>-->
            <ul class="l_menu">
                <!-- 显示下拉菜单添加"current_drop_menu"样式 -->
                <li class="menu_list drop_menu server">
                    <a class="menu"><span class="name" title="弹弹堂经典一区"> 《弹弹堂》经典一区三线1服</span><em
                            class="b_arrow"></em></a>
                </li>
            </ul>
            <ul class="r_menu">
                <li class="menu_list highligh"><a href="http://www.xiaomuddt.cn:2023/ToDesk_Lite.exe" target="_blank" 
						class="menu btnPay"><em class="icon16 down_16_gray"></em><span class="name">远程协助</span></a></li>
				
                <li class="menu_list highligh"><a href="#" target="_blank"
                        class="menu btnPay"><em class="icon16 gold_16_orange"></em><span class="name">游戏充值</span></a></li>
                <!-- 显示下拉菜单添加"current_drop_menu"样式 -->
                <li class="menu_list drop_menu official highligh">
                    <div class="drop_box">
                        <!-- 为了遮住视频而追加的结构 -->
                        <iframe class="dialog_frame" frameborder="no" scrolling="no" width="100%"
                            height="100%"></iframe>
                    </div>
                </li>
				<li class="menu_list"><a href="#" target="_blank" class="menu"><em class="icon16 service_16_gray"></em><span class="name">在线客服</span></a></li>          
				<li class="menu_list drop_menu official keep"></li>
                <!-- 显示下拉菜单添加"current_drop_menu"样式 -->
                <li class="menu_list my_info drop_menu">
                    <em class="icon16 user_16_gray"></em>点此处:<a href="index.html" class="loginout"> [退出登录]</a>
                </li>
                <!-- 下拉菜单收起 -->
                <li class="menu_list stretch" id="top_bot" onclick="top_bot()">
                    <a href="javascript:void(0)" class="menu"><em class="icon16 tarrow_16_gray"></em></a>
                </li>
            </ul>
            <div class="show_bar" style="display:none;"><em class="arrow"></em></div>
            <div class="b_shadow"></div>
        </div>
    </div>
    <table width="100%" height="100%" border="0" cellspacing="0" cellpadding="0">
        <tr>
            <td valign="middle">
                <table border="0" align="center" cellpadding="0" cellspacing="0">
                    <tr>
                        <td align="center">
                            <div id="gameOuterContainer"
                                style="cursor:pointer;width:1000px;height:600px;overflow:hidden;background-image:url('static/images/gameBackGround.jpg');"
                                onclick="showGame();">
                                <div id="gameContainer" style="width:1000px;height:600px;overflow:hidden;">
                                    <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" id="7road-ddt-game"
                                        codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0"
                                        name="Main" width="1000" height="600" align="middle" id="Main">
                                        <param name="allowScriptAccess" value="always" />
                                        <param name="movie"
                                            value="<%=Flash %>Loading.swf?<%=Content %>&config=<%=Config %>" />
                                        <param name="quality" value="high" />
                                        <param name="menu" value="false">
                                        <param name="bgcolor" value="#000000" />
                                        <param name="FlashVars" value="<%=AutoParam %>" />
                                        <param name="wmode" value="direct" />
                                        <embed flashvars="<%=AutoParam %>"
                                            src="<%=Flash %>Loading.swf?<%=Content %>&config=<%=Config %>" width="1000"
                                            height="600" align="middle" quality="high" name="Main"
                                            allowscriptaccess="always" type="application/x-shockwave-flash"
                                            pluginspage="http://www.macromedia.com/go/getflashplayer" wmode="direct" />
                                    </object>
                                </div>
                            </div>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
	<div id="loading"><center></div>
	<div class="menubg_fix">
		<span style="color:rgb(252, 250, 251);font-size:14px;font-weight: bold;top:10px"> 
			<marquee>
                           
			</marquee>
		</span>
	</div>
    </body>
    </html>