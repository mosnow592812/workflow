function getToken() {
    alert(1);
    chrome.cookies.get({url: 'https://www.tuqiang.net', name:'token'}, function(cookie) {
        console.log(cookie, '--------cookie--------');
        alert(cookie);
    });
}