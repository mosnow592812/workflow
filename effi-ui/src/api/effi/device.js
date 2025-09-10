import request from '@/utils/request'

// 查询员工角度列表
export function listDevice(query) {
  return request({
    url: '/effi/device/list',
    method: 'get',
    params: query
  })
}

// 查询员工角度详细
export function getDevice(id) {
  return request({
    url: '/effi/device/' + id,
    method: 'get'
  })
}

// 新增员工角度
export function addDevice(data) {
  return request({
    url: '/effi/device',
    method: 'post',
    data: data
  })
}

// 修改员工角度
export function updateDevice(data) {
  return request({
    url: '/effi/device',
    method: 'put',
    data: data
  })
}

// 删除员工角度
export function delDevice(id) {
  return request({
    url: '/effi/device/' + id,
    method: 'delete'
  })
}
