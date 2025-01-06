import request from '@/utils/request'

// 查询告警信息列表
export function listTq_alarm(query) {
  return request({
    url: '/workflow/tq_alarm/list',
    method: 'get',
    params: query
  })
}

// 查询告警信息详细
export function getTq_alarm(id) {
  return request({
    url: '/workflow/tq_alarm/' + id,
    method: 'get'
  })
}

// 新增告警信息
export function addTq_alarm(data) {
  return request({
    url: '/workflow/tq_alarm',
    method: 'post',
    data: data
  })
}

// 修改告警信息
export function updateTq_alarm(data) {
  return request({
    url: '/workflow/tq_alarm',
    method: 'put',
    data: data
  })
}

// 删除告警信息
export function delTq_alarm(id) {
  return request({
    url: '/workflow/tq_alarm/' + id,
    method: 'delete'
  })
}
