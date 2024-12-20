import request from '@/utils/request'

// 查询工作指标列表
export function listNorm(query) {
  return request({
    url: '/workflow/norm/list',
    method: 'get',
    params: query
  })
}

// 查询工作指标详细
export function getNorm(id) {
  return request({
    url: '/workflow/norm/' + id,
    method: 'get'
  })
}

// 新增工作指标
export function addNorm(data) {
  return request({
    url: '/workflow/norm',
    method: 'post',
    data: data
  })
}

// 修改工作指标
export function updateNorm(data) {
  return request({
    url: '/workflow/norm',
    method: 'put',
    data: data
  })
}

// 删除工作指标
export function delNorm(id) {
  return request({
    url: '/workflow/norm/' + id,
    method: 'delete'
  })
}
  // 获取工作ID
export function getNormwk_work() {
  return request({
    url: '/workflow/norm/wk_work/dict',
    method: 'get'
  })
}
