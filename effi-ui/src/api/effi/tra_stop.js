import request from '@/utils/request'

// 查询工牌轨迹停留数据列表
export function listTra_stop(query) {
  return request({
    url: '/effi/tra_stop/list',
    method: 'get',
    params: query
  })
}

// 查询工牌轨迹停留数据详细
export function getTra_stop(id) {
  return request({
    url: '/effi/tra_stop/' + id,
    method: 'get'
  })
}

// 新增工牌轨迹停留数据
export function addTra_stop(data) {
  return request({
    url: '/effi/tra_stop',
    method: 'post',
    data: data
  })
}

// 修改工牌轨迹停留数据
export function updateTra_stop(data) {
  return request({
    url: '/effi/tra_stop',
    method: 'put',
    data: data
  })
}

// 删除工牌轨迹停留数据
export function delTra_stop(id) {
  return request({
    url: '/effi/tra_stop/' + id,
    method: 'delete'
  })
}
