import request from '@/utils/request'

// 查询任务指标结果列表
export function listTast_norm(query) {
  return request({
    url: '/workflow/tast_norm/list',
    method: 'get',
    params: query
  })
}

// 查询任务指标结果详细
export function getTast_norm(id) {
  return request({
    url: '/workflow/tast_norm/' + id,
    method: 'get'
  })
}

// 新增任务指标结果
export function addTast_norm(data) {
  return request({
    url: '/workflow/tast_norm',
    method: 'post',
    data: data
  })
}

// 修改任务指标结果
export function updateTast_norm(data) {
  return request({
    url: '/workflow/tast_norm',
    method: 'put',
    data: data
  })
}

// 删除任务指标结果
export function delTast_norm(id) {
  return request({
    url: '/workflow/tast_norm/' + id,
    method: 'delete'
  })
}
  // 获取任务ID
export function getTast_normwk_work_task() {
  return request({
    url: '/workflow/tast_norm/wk_work_task/dict',
    method: 'get'
  })
}
