import request from '@/utils/request'

// 查询工作告警列表
export function listAlarm(query) {
  return request({
    url: '/workflow/alarm/list',
    method: 'get',
    params: query
  })
}

// 查询工作告警详细
export function getAlarm(id) {
  return request({
    url: '/workflow/alarm/' + id,
    method: 'get'
  })
}

// 新增工作告警
export function addAlarm(data) {
  return request({
    url: '/workflow/alarm',
    method: 'post',
    data: data
  })
}

// 修改工作告警
export function updateAlarm(data) {
  return request({
    url: '/workflow/alarm',
    method: 'put',
    data: data
  })
}

// 删除工作告警
export function delAlarm(id) {
  return request({
    url: '/workflow/alarm/' + id,
    method: 'delete'
  })
}
