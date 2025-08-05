import request from '@/utils/request'

// 查询工作内容（员工/工种/围栏）列表
export function listWork(query) {
  return request({
    url: '/effi/work/list',
    method: 'get',
    params: query
  })
}

// 查询工作内容（员工/工种/围栏）详细
export function getWork(id) {
  return request({
    url: '/effi/work/' + id,
    method: 'get'
  })
}

// 新增工作内容（员工/工种/围栏）
export function addWork(data) {
  return request({
    url: '/effi/work',
    method: 'post',
    data: data
  })
}

// 修改工作内容（员工/工种/围栏）
export function updateWork(data) {
  return request({
    url: '/effi/work',
    method: 'put',
    data: data
  })
}

// 删除工作内容（员工/工种/围栏）
export function delWork(id) {
  return request({
    url: '/effi/work/' + id,
    method: 'delete'
  })
}
