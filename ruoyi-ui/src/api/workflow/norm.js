import request from '@/utils/request'

// 查询任务指标结果列表
export function listNorm(query) {
  return request({
    url: '/workflow/norm/list',
    method: 'get',
    params: query
  })
}

// 查询任务指标结果详细
export function getNorm(id) {
  return request({
    url: '/workflow/norm/' + id,
    method: 'get'
  })
}

// 新增任务指标结果
export function addNorm(data) {
  return request({
    url: '/workflow/norm',
    method: 'post',
    data: data
  })
}

// 修改任务指标结果
export function updateNorm(data) {
  return request({
    url: '/workflow/norm',
    method: 'put',
    data: data
  })
}

// 删除任务指标结果
export function delNorm(id) {
  return request({
    url: '/workflow/norm/' + id,
    method: 'delete'
  })
}
