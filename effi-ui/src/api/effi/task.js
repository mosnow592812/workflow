import request from '@/utils/request'

// 查询任务列表
export function listTask(query) {
  return request({
    url: '/effi/task/list',
    method: 'get',
    params: query
  })
}

// 查询任务详细
export function getTask(taskId) {
  return request({
    url: '/effi/task/' + taskId,
    method: 'get'
  })
}

// 新增任务
export function addTask(data) {
  return request({
    url: '/effi/task',
    method: 'post',
    data: data
  })
}

// 修改任务
export function updateTask(data) {
  return request({
    url: '/effi/task',
    method: 'put',
    data: data
  })
}

// 删除任务
export function delTask(taskId) {
  return request({
    url: '/effi/task/' + taskId,
    method: 'delete'
  })
}
  // 获取工作区域
export function getTaskeffi_space() {
  return request({
    url: '/effi/space/list',
    method: 'get'
  })
}

 // 获取工作区域
export function getEmployee() {
  return request({
    url: '/effi/task/queryEmployee',
    method: 'get'
  })
}
