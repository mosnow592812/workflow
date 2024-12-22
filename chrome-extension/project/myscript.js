setTimeout(function (){
    chrome.cookies.get({url: 'https://www.tuqiang.net', name:'token'}, function(cookie) {
        console.log(cookie, '--------cookie--------');
    });
}, 1000);