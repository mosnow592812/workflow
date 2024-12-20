import request from '@/utils/request'

// 查询工作任务列表
export function listTask(query) {
  return request({
    url: '/workflow/task/list',
    method: 'get',
    params: query
  })
}

// 查询工作任务详细
export function getTask(id) {
  return request({
    url: '/workflow/task/' + id,
    method: 'get'
  })
}

// 新增工作任务
export function addTask(data) {
  return request({
    url: '/workflow/task',
    method: 'post',
    data: data
  })
}

// 修改工作任务
export function updateTask(data) {
  return request({
    url: '/workflow/task',
    method: 'put',
    data: data
  })
}

// 删除工作任务
export function delTask(id) {
  return request({
    url: '/workflow/task/' + id,
    method: 'delete'
  })
}
    // 获取任务ID
export function getTaskwk_work() {
  return request({
    url: '/workflow/task/wk_work/dict',
    method: 'get'
  })
}
// 获取员工ID
export function getTasksys_user() {
  return request({
    url: '/workflow/task/sys_user/dict',
    method: 'get'
  })
}
