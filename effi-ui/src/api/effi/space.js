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

// 获取用户列表（巡查员）
export function getUsers() {
  return request({
    url: '/effi/space/users',
    method: 'get'
  })
}

// 获取部门列表（项目）
export function getDepts() {
  return request({
    url: '/effi/space/depts',
    method: 'get'
  })
}

// 获取土地等级字典数据
export function getLandGrades() {
  return request({
    url: '/effi/space/landGrades',
    method: 'get'
  })
}
