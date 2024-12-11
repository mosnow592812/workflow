import request from '@/utils/request'

// 查询前端系统设置列表
export function listSetting(query) {
  return request({
    url: '/education/setting/list',
    method: 'get',
    params: query
  })
}

// 查询前端系统设置详细
export function getSetting(id) {
  return request({
    url: '/education/setting/' + id,
    method: 'get'
  })
}

// 新增前端系统设置
export function addSetting(data) {
  return request({
    url: '/education/setting',
    method: 'post',
    data: data
  })
}

// 修改前端系统设置
export function updateSetting(data) {
  return request({
    url: '/education/setting',
    method: 'put',
    data: data
  })
}

// 删除前端系统设置
export function delSetting(id) {
  return request({
    url: '/education/setting/' + id,
    method: 'delete'
  })
}
