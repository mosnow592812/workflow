import request from '@/utils/request'

// 查询员工角度列表
export function listCount_device(query) {
  return request({
    url: '/effi/count_device/list',
    method: 'get',
    params: query
  })
}

// 查询员工角度详细
export function getCount_device(id) {
  return request({
    url: '/effi/count_device/' + id,
    method: 'get'
  })
}

// 新增员工角度
export function addCount_device(data) {
  return request({
    url: '/effi/count_device',
    method: 'post',
    data: data
  })
}

// 修改员工角度
export function updateCount_device(data) {
  return request({
    url: '/effi/count_device',
    method: 'put',
    data: data
  })
}

// 删除员工角度
export function delCount_device(id) {
  return request({
    url: '/effi/count_device/' + id,
    method: 'delete'
  })
}
