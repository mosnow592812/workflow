import request from '@/utils/request'

// 查询工牌行程数据列表
export function listTra_trip(query) {
  return request({
    url: '/effi/tra_trip/list',
    method: 'get',
    params: query
  })
}

// 查询工牌行程数据详细
export function getTra_trip(id) {
  return request({
    url: '/effi/tra_trip/' + id,
    method: 'get'
  })
}

// 新增工牌行程数据
export function addTra_trip(data) {
  return request({
    url: '/effi/tra_trip',
    method: 'post',
    data: data
  })
}

// 修改工牌行程数据
export function updateTra_trip(data) {
  return request({
    url: '/effi/tra_trip',
    method: 'put',
    data: data
  })
}

// 删除工牌行程数据
export function delTra_trip(id) {
  return request({
    url: '/effi/tra_trip/' + id,
    method: 'delete'
  })
}
