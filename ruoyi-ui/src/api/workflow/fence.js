import request from '@/utils/request'

// 查询围栏数据（图强）列表
export function listFence(query) {
  return request({
    url: '/workflow/fence/list',
    method: 'get',
    params: query
  })
}

// 查询围栏数据（图强）详细
export function getFence(id) {
  return request({
    url: '/workflow/fence/' + id,
    method: 'get'
  })
}

// 新增围栏数据（图强）
export function addFence(data) {
  return request({
    url: '/workflow/fence',
    method: 'post',
    data: data
  })
}

// 修改围栏数据（图强）
export function updateFence(data) {
  return request({
    url: '/workflow/fence',
    method: 'put',
    data: data
  })
}

// 删除围栏数据（图强）
export function delFence(id) {
  return request({
    url: '/workflow/fence/' + id,
    method: 'delete'
  })
}
