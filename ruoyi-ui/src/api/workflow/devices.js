import request from '@/utils/request'

// 查询设备列（图强）列表
export function listDevices(query) {
  return request({
    url: '/workflow/devices/list',
    method: 'get',
    params: query
  })
}

// 查询设备列（图强）详细
export function getDevices(id) {
  return request({
    url: '/workflow/devices/' + id,
    method: 'get'
  })
}

// 新增设备列（图强）
export function addDevices(data) {
  return request({
    url: '/workflow/devices',
    method: 'post',
    data: data
  })
}

// 修改设备列（图强）
export function updateDevices(data) {
  return request({
    url: '/workflow/devices',
    method: 'put',
    data: data
  })
}

// 删除设备列（图强）
export function delDevices(id) {
  return request({
    url: '/workflow/devices/' + id,
    method: 'delete'
  })
}
