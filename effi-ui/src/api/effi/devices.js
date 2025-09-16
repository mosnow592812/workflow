import request from '@/utils/request'

// 查询用户列（图强）列表
export function listDevices(query) {
  return request({
    url: '/effi/devices/list',
    method: 'get',
    params: query
  })
}

// 查询用户列（图强）详细
export function getDevices(id) {
  return request({
    url: '/effi/devices/' + id,
    method: 'get'
  })
}

// 查询可绑定设备列表
export function getAuthDevices(userId) {
  return request({
    url: '/effi/devices/authDevices' + userId,
    method: 'get'
  })
}


// 新增用户列（图强）
export function addDevices(data) {
  return request({
    url: '/effi/devices',
    method: 'post',
    data: data
  })
}

// 修改用户列（图强）
export function updateDevices(data) {
  return request({
    url: '/effi/devices',
    method: 'put',
    data: data
  })
}

// 删除用户列（图强）
export function delDevices(id) {
  return request({
    url: '/effi/devices/' + id,
    method: 'delete'
  })
}
