import request from '@/utils/request'

// 查询围栏数据列表
export function listFence(query) {
  return request({
    url: '/effi/fence/list',
    method: 'get',
    params: query
  })
}

// 查询围栏数据详细
export function getFence(id) {
  return request({
    url: '/effi/fence/' + id,
    method: 'get'
  })
}

// 新增围栏数据
export function addFence(data) {
  return request({
    url: '/effi/fence',
    method: 'post',
    data: data
  })
}

// 修改围栏数据
export function updateFence(data) {
  return request({
    url: '/effi/fence',
    method: 'put',
    data: data
  })
}

// 删除围栏数据
export function delFence(id) {
  return request({
    url: '/effi/fence/' + id,
    method: 'delete'
  })
}
