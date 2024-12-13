import request from '@/utils/request'

// 查询工作内容列表
export function listWork(query) {
  return request({
    url: '/workflow/work/list',
    method: 'get',
    params: query
  })
}

// 查询工作内容详细
export function getWork(id) {
  return request({
    url: '/workflow/work/' + id,
    method: 'get'
  })
}

// 新增工作内容
export function addWork(data) {
  return request({
    url: '/workflow/work',
    method: 'post',
    data: data
  })
}

// 修改工作内容
export function updateWork(data) {
  return request({
    url: '/workflow/work',
    method: 'put',
    data: data
  })
}

// 删除工作内容
export function delWork(id) {
  return request({
    url: '/workflow/work/' + id,
    method: 'delete'
  })
}
  // 获取用户列表
export function getWorksys_user() {
  return request({
    url: '/workflow/work/sys_user/dict',
    method: 'get'
  })
}
