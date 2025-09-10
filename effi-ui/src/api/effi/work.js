import request from '@/utils/request'

// 查询工作角度列表
export function listWork(query) {
  return request({
    url: '/effi/work/list',
    method: 'get',
    params: query
  })
}

// 查询工作角度详细
export function getWork(id) {
  return request({
    url: '/effi/work/' + id,
    method: 'get'
  })
}

// 新增工作角度
export function addWork(data) {
  return request({
    url: '/effi/work',
    method: 'post',
    data: data
  })
}

// 修改工作角度
export function updateWork(data) {
  return request({
    url: '/effi/work',
    method: 'put',
    data: data
  })
}

// 删除工作角度
export function delWork(id) {
  return request({
    url: '/effi/work/' + id,
    method: 'delete'
  })
}
