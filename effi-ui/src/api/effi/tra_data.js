import request from '@/utils/request'

// 查询工牌轨迹数据列表
export function listTra_data(query) {
  return request({
    url: '/effi/tra_data/list',
    method: 'get',
    params: query
  })
}

// 查询工牌轨迹数据详细
export function getTra_data(id) {
  return request({
    url: '/effi/tra_data/' + id,
    method: 'get'
  })
}

// 新增工牌轨迹数据
export function addTra_data(data) {
  return request({
    url: '/effi/tra_data',
    method: 'post',
    data: data
  })
}

// 修改工牌轨迹数据
export function updateTra_data(data) {
  return request({
    url: '/effi/tra_data',
    method: 'put',
    data: data
  })
}

// 删除工牌轨迹数据
export function delTra_data(id) {
  return request({
    url: '/effi/tra_data/' + id,
    method: 'delete'
  })
}
