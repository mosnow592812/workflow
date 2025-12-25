var commUserId = 3618609;
var token = '4e0ce3f529c64e263354f46fd5ee06af8bcf6843a46f7ec5050868577d8914eb';
// var DATA_HOST = 'http://192.168.1.28:9001';
var DATA_HOST = 'http://192.168.1.23:9001'
var startTime = '2024-10-31 23:59:59';
var endTime = '2025-03-28 23:59:59';
var imei = ['868755131228918','868755131225328','868755131229130'];















function getCookie(cookieName) {
    var cookieString = document.cookie;
    var cookies = cookieString.split("; ");
    for (var i = 0; i < cookies.length; i++) {
        var cookie = cookies[i].split("=");
        if (cookie[0] === cookieName) {
            return cookie[1];
        }
    }
    return null;
}

function initAsyncDevice() {
    var seachDeviceBtn = $('#mainIframe').contents().find('.rc-virtual-list-holder').contents();
    console.log(seachDeviceBtn)
    if (!seachDeviceBtn) {
        return;
    }

    var asyncDeviceBtn = $('<button id="asyncDeviceList" class="btn btn-danger btn-sm" style="margin-right: 10px;">1111111111111111数据</button>');
    asyncDeviceBtn.insertBefore(seachDeviceBtn);

    var token = getCookie('token');
    asyncDeviceBtn.click(async function() {
        var num = 10;// 页码
        for (var i = 1; i <= num; i++) {
            console.log('q------------' + i)
            const data = await queryDevices();
            if(data.length == 0){
                break;
            }else{
                for(let j=0;j<data.length;j++){
                    $.ajax({
                        url: DATA_HOST + '/tuqiang/syncDevices',
                        contentType: 'application/json; charset=UTF-8',
                        type: 'POST',
                        data: {
                            imei : data[j].imei,
                            deviceName: data[j].deviceName,
                            userId: data[j].userId,
                            createTime: data[j].createTime
                        },
                        success: function(res) {
                            alert('成功！')
                        },
                        error: function(err) {
                            console.log(err);
                        }
                    });
                }
            }
        }
    });
}

function asyncFenceList() {
    var that = this;
    var mainIframe = $('#mainIframe').contents();
    var titlebar = mainIframe.find('.lefttempmain .titlebar');
    console.log(titlebar)
    var asyncFenceBtn = $('<button id="asyncFenceList" class="btn btn-primary btn-sm" style="margin-right: 10px;margin-top:10px;">同步围栏</button></br>');
    var asyncDeviceBtn = $('<button id="asyncDeviceList" class="btn btn-success btn-sm" style="margin-right: 10px;display:block;">同步设备</button></br>');

    // 同步行程advanced_search
    var targetWrap = mainIframe.find("#advanced_search").contents().find('.ant-row');

    console.log(targetWrap)
    var asyncTraTripBtn = $('<button id="asyncTraTrip" class="btn btn-warning btn-sm" style="margin-right: 10px;display:block;">同步行程</button></br>');

    // 同步轨迹
    var traDataWrap = $("#root").contents();
    var targetClzss = traDataWrap.find('.position-relative .w-transition');
    var asyncTraDataBtn = $('<button id="asyncTraData" class="btn btn-info btn-sm" style="margin-right: 10px;display:block;">同步轨迹</button></br>');
    // 停留数据
    var asyncStopDataBtn = $('<button id="asyncTraData" class="btn btn-primary btn-sm" style="margin-right: 10px;display:block;">同步停留</button></br>');
    // 警告数据
    var asyncAlarmDataBtn = $('<button id="asyncTraData" class="btn btn-success btn-sm" style="margin-right: 10px;display:block;">同步警告</button></br>');


    var addfenceBtn = $('<button id="addFence" class="btn btn-info btn-sm" style="margin-right: 10px;display:block;">添加围栏</button></br>');
    addfenceBtn.insertAfter(titlebar);
    //////// 插入围栏
    addfenceBtn.click(function(){
//        var fences = [{lon:'116.21305315',lat:'39.89134646'},{lon:'116.2140721',lat:'39.89136093'},
//                        {lon:'116.21258009',lat:'39.89281315'},{lon:'116.21337258',lat:'39.89285532'}]
 var fences = [{lon:'116.2236763889',lat:'39.896555675986'},{lon:'116.22303079922',lat:'39.896572968791'},
                        {lon:'116.2232024334',lat:'39.898024025007'},{lon:'116.22399438949',lat:'39.898062905399'}]
// "[{\"lat\":39.887260026113445,\"lon\":116.22745282690506},{\"lat\":39.88702473130501,\"lon\":116.22743036926732},
//  {\"lat\":39.88690016313571,\"lon\":116.22950096346781},{\"lat\":39.88728078738098,\"lon\":116.22953240416066},
//  {\"lat\":39.88729808843243,\"lon\":116.22745282690506},{\"lat\":39.887260026113445,\"lon\":116.22745282690506}]"

                var upUrl = 'https://www.tuqiang.net/config/addFence';
                 $.ajax({
                                url: upUrl,
                                header: {
                                    contentType: 'application/x-www-form-urlencoded; charset=UTF-8', //'application/json',
                                },
                                type: 'POST',
                                data: {
                                    coorType: 'bd09ll',
                                    token: token,
                                    fenceName: '17号地测试数据',
                                    fenceJson: JSON.stringify(fences),
                                    shape: 'polygon',
                                    userId: commUserId
                                },
                                success: function(res) {
                                    console.log(res)

                                },
                                error: function(err) {
                                    console.log(err);
                                }
                            });
    })




    asyncFenceBtn.insertBefore(titlebar);// 围栏
    asyncDeviceBtn.insertAfter(titlebar);// 设备
    asyncTraTripBtn.insertAfter(titlebar);// 行程
    asyncTraDataBtn.insertAfter(titlebar);// 轨迹数据
    asyncStopDataBtn.insertAfter(titlebar);// 停留数据
    asyncAlarmDataBtn.insertAfter(titlebar);// 警告数据

    asyncAlarmDataBtn.click(async ()=>{
        var num = 99;// 页码
        for (var i = 1; i <= num; i++) {
            console.log('当前页码------' + i)
            const alarmData = await queryAlarms(i);
            if(alarmData.length == 0){
                break;
            }else{
                for(let j=0;j<alarmData.length;j++){
                    $.ajax({
                        url: DATA_HOST + '/traTrip/syncAlarmData',
                        contentType: 'application/x-www-form-urlencoded; charset=UTF-8', //'application/json',
                        type: 'POST',
                        data: {
                            id: alarmData[j].id,
                            imei: alarmData[j].imei,
                            deviceName: alarmData[j].deviceName,
                            createTime: alarmData[j].createTime,
                            alarmAddr: alarmData[j].alarmAddr,
                            alarmMsg: alarmData[j].alarmMsg,
                            latitude: alarmData[j].latitude,
                            longitude: alarmData[j].longitude,
                            deviceSpecies: alarmData[j].deviceSpecies,
                            readStatus: alarmData[j].readStatus,
                            updateTime: alarmData[j].updateTime,
                            alarmTime: alarmData[j].alarmTime,
                            alarmType: alarmData[j].alarmType
                        },
                        success: function(res) {
                            // console.log(res)
                        },
                        error: function(err) {
                            console.log(err);
                        }
                    });
                }
                console.log('同步中。。。。当前页---'+i)
            }
        }
    })

    asyncStopDataBtn.click(()=>{
        console.log('停留数据')
        var token = getCookie('token');
        return new Promise(resolve=>{
            $.ajax({
                url: 'https://www.tutuiot.com/es/getStopSegment',
                header: {
                    contentType: 'multipart/form-data; boundary=----WebKitFormBoundaryXaI5hOvedEKQS93R', //'application/json',
                },
                type: 'POST',
                data: {
                    userId: commUserId,
                    token: token,
                    endTime: endTime,
                    startTime: startTime,
                    page: 1,
                    pageSize: 100,
                },
                success: function(res) {
                    console.log(res)
                    that.batchInsertData(res.data,
                        ['id','imei','deviceName','stayTime','startTime','endtime','address','longitude','latitude','stopType','stopMode']
                        ,'/traTrip/asyncStopData')
                },
                error: function(err) {
                    console.log(err);
                }
            });
        })
    })

    asyncTraDataBtn.click(function(){
        console.log('轨迹数据')
        var token = getCookie('token');

        imei.forEach(i=>{
                console.log(i)
            $.ajax({
                url: 'https://www.tutuiot.com/cassandra/getGpsHis?token='
                    +token+'&pageSize=10000&startTime='+startTime+'&endTime='+endTime+'&imei='
                    +i+'&locTypes=0',
                header: {
                    contentType: 'multipart/form-data; boundary=----WebKitFormBoundaryXaI5hOvedEKQS93R', //'application/json',
                },
                type: 'POST',
                success: async function(res) {
                    console.log(res)
                    var size = 500; // 单次上传数量
                    const list = res.data;
                    var totalChunk = Math.ceil(list.length / size); // 总批次
                    var successCount = 0;
                    var failCount = 0;
                    const failMessages = [];
                    console.log(list.length+'---'+totalChunk)
                    if(list.length > 0){
                        console.log(111)
                        for (var i = 0; i < totalChunk; i++) {
                            const start = i * size;
                            const end = start + size;
                            const curList = list.slice(start, end);
                            console.log(JSON.stringify(curList))
                            try {
                                await that.batchAddData(curList);
                                successCount += curList.length;
                            } catch (error) {
                                failCount += curList.length;
                                failMessages.push(`第 ${i+1} 批处理失败: ${error.message}`);
                                console.error(`第 ${i+1} 批处理失败:`, error);
                                break
                            }

                        }
                    }

                    // that.batchInsertData(res.data,
                    // ['imei','deviceName','createTime','gpsTime','speed','direction','longitude','latitude','locType','delFlag']
                    // ,'/traTrip/syncTraData')
                },
                error: function(err) {
                    console.log(err);
                }
            });
        })

    })


    asyncTraTripBtn.click(function(){
        var token = getCookie('token');
            $.ajax({
                url: 'https://www.tutuiot.com/es/getTrackSegment',
                header: {
                    contentType: 'multipart/form-data; boundary=----WebKitFormBoundaryXaI5hOvedEKQS93R', //'application/json',
                },
                type: 'POST',
                data: {
                    userId: commUserId,
                    token: token,
                    endTime: endTime,
                    startTime: startTime,
                    page: 1,
                    pageSize: 100,
                },
                success: function(res) {
                    console.log(res)
                    if(res.data.length > 0){
                        that.batchInsertData(res.data,
                        ['id','imei','deviceName','createTime','startTime','endTime','startAddr','endAddr'
                            ,'startLatitude','startLongitude','endLatitude','endLongitude','highestSpeed'
                            ,'averageSpeed','mileage','totalTime','type','updateTime']
                        ,'/traTrip/syncTripData')
                    }
                },
                error: function(err) {
                    console.log(err);
                }
            });
    })


    // 同步围栏
    asyncFenceBtn.click(async function() {
        console.log('围栏')
        var num = 10;// 页码
        for (var i = 1; i <= num; i++) {
            console.log('q------------' + i)
            const fenceData = await queryFences(i);
            if(fenceData.length == 0){
                break;
            }else{
                for(let j=0;j<fenceData.length;j++){
                    $.ajax({
                        url: DATA_HOST + '/tuqiang/syncFence',
                        contentType: 'application/x-www-form-urlencoded; charset=UTF-8', //'application/json',
                        type: 'POST',
                        data: {
                            fenceId : fenceData[j].fenceId,
                            fenceName: fenceData[j].fenceName,
                            fenceJson: fenceData[j].fenceJson,
                            shape: fenceData[j].shape,
                            userId: fenceData[j].userId,
                            validFlag: fenceData[j].validFlag,
                            createTime: fenceData[j].createTime
                        },
                        success: function(res) {
                            console.log(res)
                        },
                        error: function(err) {
                            console.log(err);
                        }
                    });
                }
                console.log('同步中。。。。当前页---'+i)
            }
        }
    });
    // 同步设备
    asyncDeviceBtn.click(async function() {
        console.log('设备')
        const deviceData = await queryDevices();
        console.log(deviceData)
        for(let k=0;k<deviceData.length;k++){
            $.ajax({
                url: DATA_HOST + '/tuqiang/syncDevices',
                contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
                type: 'POST',
                data: {
                    imei : deviceData[k].imei,
                    deviceName: deviceData[k].deviceName,
                    userId: deviceData[k].userId,
                    createTime: deviceData[k].createTime
                },
                success: function(res) {
                    console.log(res)
                },
                error: function(err) {
                    console.log(err);
                }
            });
        }
    });
}
function queryDevices(){
    var token = getCookie('token');
    return new Promise(resolve=>{
        $.ajax({
            url: 'https://www.tuqiang.net/device/getDeviceList',
            contentType: 'application/x-www-form-urlencoded; charset=UTF-8', //'application/json',
            type: 'POST',
            data: {
                userId: commUserId,
                token: token,
                childFlag: 0,
                filter: 0,
                pageSize: 100,
            },
            success: function(res) {
                resolve(res.data)
            },
            error: function(err) {
                console.log(err);
            }
        });
    })
}
function queryFences(page) {
    var token = getCookie('token');
    return new Promise(resolve=>{
        $.ajax({
            url: 'https://www.tuqiang.net/config/getFenceList',
            contentType: 'application/x-www-form-urlencoded; charset=UTF-8', //'application/json',
            type: 'POST',
            data: {
                userId: commUserId,
                token: token,
                page: page,
                pageSize: 20, // 页面是 20 ，不要不一样。
            },
            success: function(res) {
                resolve(res.data)
            },
            error: function(err) {
                console.log(err);
            }
        });
    })
}

function queryAlarms(page){
    var token = getCookie('token');
    return new Promise(resolve=>{
        $.ajax({
            url: 'https://www.tutuiot.com/es/getAlarm',
            header: {
                contentType: 'multipart/form-data; boundary=----WebKitFormBoundaryXaI5hOvedEKQS93R', //'application/json',
            },
            type: 'POST',
            data: {
                userId: commUserId,
                token: token,
                page: page,
                pageSize: 100, // 页面是 100 ，不要不一样。
            },
            success: function(res) {
                resolve(res.data)
            },
            error: function(err) {
                console.log(err);
            }
        });
    })
}

function batchAddData(list){
    $.ajax({
        url: DATA_HOST + '/effi/tra_data/batchAdd',
        headers: {
            'content-type': 'application/json',
            'Authorization': 'Bearer ' + token
        },
        type: 'POST',
        data: JSON.stringify(list),
        success: function(res) {
            console.log(res)
        },
        error: function(err) {
            console.log(err);
        }
    });
}

function batchInsertData(list,data,url){
    console.log(url + '---总条数：' + list.length)
    var count = 0;
    list.forEach(d=>{
        let obj = {}
        data.forEach(i=>{
            if(i == 'endtime'){
                obj['endTime'] = d[i]
            }else{
                obj[i] = d[i]
            }
        })
        console.log(obj)
        $.ajax({
            url: DATA_HOST + url,
            contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
            type: 'POST',
            data: obj,
            success: function(res) {
                console.log(res)
            },
            error: function(err) {
                console.log(err);
            }
        });
        count++
    })
    console.log(url + '---执行条数：' + count)
}

// 插件页面初始化
function init() {

    // initAsyncDevice(); // 同步设备地址
    let toDay = new Date();
    let noToday = new Date(toDay.getTime() - 24 * 60 * 60 * 1000 * 30);
    this.startTime = noToday.getFullYear() + '-' + (noToday.getMonth()+1) + '-' + noToday.getDate()
        + ' ' + noToday.getHours() + ':' + noToday.getMinutes() + ':' + noToday.getSeconds();
    this.endTime = toDay.getFullYear() + '-' + (toDay.getMonth()+1) + '-' + toDay.getDate()
            + ' ' + toDay.getHours() + ':' + toDay.getMinutes() + ':' + toDay.getSeconds();

    asyncFenceList(); // 同步围栏

}
setTimeout(function() {
    init();
    var cookie = getCookie('token');
    console.log(cookie, 'cookie------');



}, 1000);