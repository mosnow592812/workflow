import request from '@/utils/request'

// 查询工种角度列表
export function listCount_type(query) {
  return request({
    url: '/effi/count_type/list',
    method: 'get',
    params: query
  })
}

// 查询工种角度详细
export function getCount_type(id) {
  return request({
    url: '/effi/count_type/' + id,
    method: 'get'
  })
}

// 新增工种角度
export function addCount_type(data) {
  return request({
    url: '/effi/count_type',
    method: 'post',
    data: data
  })
}

// 修改工种角度
export function updateCount_type(data) {
  return request({
    url: '/effi/count_type',
    method: 'put',
    data: data
  })
}

// 删除工种角度
export function delCount_type(id) {
  return request({
    url: '/effi/count_type/' + id,
    method: 'delete'
  })
}
