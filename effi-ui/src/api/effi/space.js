import request from '@/utils/request'

// 查询工作场地列表
export function listSpace(query) {
  return request({
    url: '/effi/space/list',
    method: 'get',
    params: query
  })
}

// 查询工作场地详细
export function getSpace(id) {
  return request({
    url: '/effi/space/' + id,
    method: 'get'
  })
}

// 新增工作场地
export function addSpace(data) {
  return request({
    url: '/effi/space',
    method: 'post',
    data: data
  })
}

// 修改工作场地
export function updateSpace(data) {
  return request({
    url: '/effi/space',
    method: 'put',
    data: data
  })
}

// 删除工作场地
export function delSpace(id) {
  return request({
    url: '/effi/space/' + id,
    method: 'delete'
  })
}
  // 获取围栏ID
export function getSpaceeffi_tq_fence() {
  return request({
    url: '/effi/space/effi_tq_fence/dict',
    method: 'get'
  })
}
