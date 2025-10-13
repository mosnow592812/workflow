import request from '@/utils/request'

// 查询工作内容列表
export function listWork(query) {
  return request({
    url: '/effi/work/list',
    method: 'get',
    params: query
  })
}

// 查询工作内容详细
export function getWork(id) {
  return request({
    url: '/effi/work/' + id,
    method: 'get'
  })
}

// 新增工作内容
export function addWork(data) {
  return request({
    url: '/effi/work',
    method: 'post',
    data: data
  })
}

// 修改工作内容
export function updateWork(data) {
  return request({
    url: '/effi/work',
    method: 'put',
    data: data
  })
}

// 删除工作内容
export function delWork(id) {
  return request({
    url: '/effi/work/' + id,
    method: 'delete'
  })
}
      // 获取工种类型
export function getWorkeffi_type() {
  return request({
    url: '/effi/work/effi_type/dict',
    method: 'get'
  })
}
// 获取工作人员
export function getWorkeffi_tq_devices() {
  return request({
    url: '/effi/work/effi_tq_devices/dict',
    method: 'get'
  })
}
// 获取工作场地
export function getWorkeffi_tq_fence() {
  return request({
    url: '/effi/work/effi_tq_fence/dict',
    method: 'get'
  })
}

// 查询当前工作分析数据
export function queryWorkAnalyzeInfo(id) {
  return request({
    url: '/effi/work/queryWorkAnalyzeInfo/' + id,
    method: 'get'
  })
}
