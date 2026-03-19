import request from '@/utils/request'

// 查询午休配置列表
export function listRestConfig(query) {
  return request({
    url: '/effi/restConfig/list',
    method: 'get',
    params: query
  })
}

// 获取午休配置详情
export function getRestConfig(id) {
  return request({
    url: '/effi/restConfig/' + id,
    method: 'get'
  })
}

// 获取默认配置
export function getDefaultRestConfig() {
  return request({
    url: '/effi/restConfig/default',
    method: 'get'
  })
}

// 新增午休配置
export function addRestConfig(data) {
  return request({
    url: '/effi/restConfig',
    method: 'post',
    data: data
  })
}

// 修改午休配置
export function updateRestConfig(data) {
  return request({
    url: '/effi/restConfig',
    method: 'put',
    data: data
  })
}

// 删除午休配置
export function delRestConfig(ids) {
  return request({
    url: '/effi/restConfig/' + ids,
    method: 'delete'
  })
}
