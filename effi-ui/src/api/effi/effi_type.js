import request from '@/utils/request'

// 查询工种类型列表
export function listEffi_type(query) {
  return request({
    url: '/effi/effi_type/list',
    method: 'get',
    params: query
  })
}

// 查询工种类型详细
export function getEffi_type(id) {
  return request({
    url: '/effi/effi_type/' + id,
    method: 'get'
  })
}

// 新增工种类型
export function addEffi_type(data) {
  return request({
    url: '/effi/effi_type',
    method: 'post',
    data: data
  })
}

// 修改工种类型
export function updateEffi_type(data) {
  return request({
    url: '/effi/effi_type',
    method: 'put',
    data: data
  })
}

// 删除工种类型
export function delEffi_type(id) {
  return request({
    url: '/effi/effi_type/' + id,
    method: 'delete'
  })
}

// 获取项目部门列表（用于按项目筛选工种）
export function getProjectDepts() {
  return request({
    url: '/effi/effi_type/projectDepts',
    method: 'get'
  })
}
