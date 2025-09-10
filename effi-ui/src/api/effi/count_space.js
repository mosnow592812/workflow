import request from '@/utils/request'

// 查询场地角度列表
export function listCount_space(query) {
  return request({
    url: '/effi/count_space/list',
    method: 'get',
    params: query
  })
}

// 查询场地角度详细
export function getCount_space(id) {
  return request({
    url: '/effi/count_space/' + id,
    method: 'get'
  })
}

// 新增场地角度
export function addCount_space(data) {
  return request({
    url: '/effi/count_space',
    method: 'post',
    data: data
  })
}

// 修改场地角度
export function updateCount_space(data) {
  return request({
    url: '/effi/count_space',
    method: 'put',
    data: data
  })
}

// 删除场地角度
export function delCount_space(id) {
  return request({
    url: '/effi/count_space/' + id,
    method: 'delete'
  })
}
