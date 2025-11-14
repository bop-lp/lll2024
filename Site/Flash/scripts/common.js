function setFavorite(path,titlename,allowvalue)
{ 
		 www=path;
		 name=titlename;
		 allowLeave=allowvalue;
}

function toLocation(url,msg){
	alert(msg);
	closeWindow("1",url);
}

function addToFavorite()
{
	var ua = navigator.userAgent.toLowerCase();
	if(ua.indexOf("msie 8")>-1){
		external.AddToFavoritesBar(www,name,'');//IE8
	}else{
		try {
			window.external.addFavorite(www, name);
		} catch(e) {
			try {
				window.sidebar.addPanel(name, www, "");//firefox
			} catch(e) {
				alert("该浏览器不支持此功能，请使用Ctrl+D进行添加");
			}
		}
	}
}

function getLocationUrl(){
	var addurl = document.location.href;
	 //thisMovie("7road-ddt-game").sendSwfNowUrl(addurl.toString());
	try{
		thisMovie("7road-ddt-game").sendSwfNowUrl(addurl.toString());
	}catch(e){
		if (window.clipboardData){
			window.clipboardData.setData("Text", addurl.toString());
		}
		else if (window.netscape){
			try {
				netscape.security.PrivilegeManager.enablePrivilege(addurl.toString());
			} catch (e) {
				alert("浏览器拒绝访问剪切板，请按F6获取地址后复制"); 
			}
			
		}else{
			alert("该浏览器不支持此功能，请按F6获取地址后复制"); 
		}
	}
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
 
 var flashCall   =false;     
 function closeWindow(flag,loginUrl) { 
 flashCall   =true;
 if(flag=="0"){
	top.opener=null; 
	top.open("","_self"); 
	top.close(); 
	 }else if(flag=="1") { 
		  //修改登陆Url
		top.location.href=loginUrl;
	 }
}
function setFlashCall(){
flashCall=true;
}

//set Active and email
var dailyTask=-1,dailyActivity=-1,dailyEmail=-1;
function setDailyTask(_dailyTask){
	dailyTask=_dailyTask;
}
function setDailyActivity(_dailyActivity){
	dailyActivity=_dailyActivity;
}

function setDailyEmail(_dailyEmail){
	dailyEmail=_dailyEmail;
}
 
window.onbeforeunload = function(e)
	{
	   if(allowLeave==1)
	   {
		
	   }
	   if(allowLeave==2||allowLeave==3)
	   {
			if(!flashCall)
			{                       
			 //这里是flash的Id
		  var message='';
			if(dailyTask != -1)
			{
			message+=dailyTask>0?'日常任务还有'+dailyTask+'个未完成\n':'日常任务：全部完成\n';
			message+=dailyActivity>0?'活动任务还有'+dailyActivity+'个未完成\n':'活动任务：全部完成\n';
			//message+=dailyEmail>0?'还有'+dailyEmail+'封未读邮件\n':'邮件：全部读取\n';		
			}
			   var browser = navigator.appName;
				if (browser == "Netscape") {
				e.preventDefault();
				return message;
			 } else {   			
				window.event.returnValue =message;
			 }	 		   
			 }
			flashCall=false;	
	   }
}
function killErrors() //杀掉所有的出错信息
{ 
	return true; 
}

window.onerror = killErrors; 
