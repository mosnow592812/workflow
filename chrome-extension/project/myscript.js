var commUserId = 3618609;
var DATA_HOST = 'http://192.168.0.178:9001';
function getCookie(cookieName) {
    var cookieString = document.cookie;
    var cookies = cookieString.split("; ");
    for(var i = 0; i < cookies.length; i++) {
        var cookie = cookies[i].split("=");
        if(cookie[0] === cookieName) {
            return cookie[1];
        }
    }
    return null;
}

function initAsyncDevice() {
    var mainIframe = $('#mainIframe').contents();

    var seachDeviceBtn = mainIframe.find('.form-row #seachDeviceListBtn');
    if(!seachDeviceBtn) {
        return;
    }
    seachDeviceBtn.parent('div').css({minWidth: '250px', marginLeft: '20px', marginRight: '20px'});

    var asyncBtn = $('<button id="asyncDeviceList" class="btn btn-danger btn-sm" style="margin-right: 10px;">同步数据</button>');
    asyncBtn.insertBefore(seachDeviceBtn);

    var token = getCookie('token');
    asyncBtn.click(function(){
        $.ajax({
            url: 'https://www.tuqiang.net/device/getDeviceList',
            contentType: 'application/x-www-form-urlencoded; charset=UTF-8', //'application/json',
            type: 'POST',
            data: {
                userId: commUserId,
                token: token,
                page: 1,
                childFlag: 0,
                filter: 0,
                pageSize: 100,
            },
            success: function(res) {
                //
                console.log(res);
                var postJson = JSON.stringify({devices:res.data});
                $.ajax({
                    url: DATA_HOST + '/tuqiang/syncDevices',
                    contentType: 'application/json; charset=UTF-8',
                    type: 'POST',
                    data: postJson,
                    success: function(res) {
                        alert('成功！')
                    },
                    error: function (err) {
                        console.log(err);
                    }
                });
            },
            error: function (err) {
                console.log(err);
            }
        });
    });
}

function asyncFenceList() {
    var mainIframe = $('#mainIframe').contents();

    var titlebar = mainIframe.find('.lefttempmain .titlebar');

    var asyncBtn = $('<button id="asyncDeviceList" class="btn btn-danger btn-sm" style="margin-right: 10px;">同步围栏</button>');
    asyncBtn.insertBefore(titlebar);
    var token = getCookie('token');
    asyncBtn.click(function(){
        $.ajax({
            url: 'https://www.tuqiang.net/config/getFenceList',
            contentType: 'application/x-www-form-urlencoded; charset=UTF-8', //'application/json',
            type: 'POST',
            data: {
                userId: commUserId,
                token: token,
                page: 1,
                pageSize: 20, // 页面是 20 ，不要不一样。
            },
            success: function(res) {
                var postJson = JSON.stringify({fences:res.data});
                $.ajax({
                    url: DATA_HOST + '/tuqiang/syncFence',
                    contentType: 'application/json; charset=UTF-8',
                    type: 'POST',
                    data: postJson,
                    success: function(res) {
                        alert('成功！')
                    },
                    error: function (err) {
                        console.log(err);
                    }
                });
            },
            error: function (err) {
                console.log(err);
            }
        });
    });

}

// 插件页面初始化
function init() {

    initAsyncDevice(); // 同步设备地址

    asyncFenceList(); // 同步围栏

}
setTimeout(function (){
    init();
    var cookie = getCookie('token');
    console.log(cookie, 'cookie------');



}, 1000);