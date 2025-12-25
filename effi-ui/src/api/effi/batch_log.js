import request from '@/utils/request'

// 查询批量操作记录列表
export function listBatch_log(query) {
  return request({
    url: '/effi/batch_log/list',
    method: 'get',
    params: query
  })
}

// 查询批量操作记录详细
export function getBatch_log(operationNo) {
  return request({
    url: '/effi/batch_log/' + operationNo,
    method: 'get'
  })
}

// 新增批量操作记录
export function addBatch_log(data) {
  return request({
    url: '/effi/batch_log',
    method: 'post',
    data: data
  })
}

// 修改批量操作记录
export function updateBatch_log(data) {
  return request({
    url: '/effi/batch_log',
    method: 'put',
    data: data
  })
}

// 删除批量操作记录
export function delBatch_log(operationNo) {
  return request({
    url: '/effi/batch_log/' + operationNo,
    method: 'delete'
  })
}
