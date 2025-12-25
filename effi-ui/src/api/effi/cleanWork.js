import request from '@/utils/request'

// 查询保洁工作数据列表
export function listCleanWork(query) {
  return request({
    url: '/effi/cleanWork/list',
    method: 'get',
    params: query
  })
}

// 查询保洁工作数据详细
export function getCleanWork(id) {
  return request({
    url: '/effi/cleanWork/' + id,
    method: 'get'
  })
}

// 新增保洁工作数据
export function addCleanWork(data) {
  return request({
    url: '/effi/cleanWork',
    method: 'post',
    data: data
  })
}

// 修改保洁工作数据
export function updateCleanWork(data) {
  return request({
    url: '/effi/cleanWork',
    method: 'put',
    data: data
  })
}

// 删除保洁工作数据
export function delCleanWork(id) {
  return request({
    url: '/effi/cleanWork/' + id,
    method: 'delete'
  })
}
  // 获取员工绑定设备ID
export function getCleanWorkeffi_tq_devices() {
  return request({
    url: '/effi/cleanWork/effi_tq_devices/dict',
    method: 'get'
  })
}
