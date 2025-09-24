import request from '@/utils/request'

// 查询工作角度列表
export function listCount_work(query) {
  return request({
    url: '/effi/count_work/list',
    method: 'get',
    params: query
  })
}

// 查询工作角度列表
export function queryCount_work(query) {
  return request({
    url: '/effi/count_work/queryList',
    method: 'get',
    params: query
  })
}

// 查询工作角度详细
export function getCount_work(id) {
  return request({
    url: '/effi/count_work/' + id,
    method: 'get'
  })
}

// 新增工作角度
export function addCount_work(data) {
  return request({
    url: '/effi/count_work',
    method: 'post',
    data: data
  })
}

// 修改工作角度
export function updateCount_work(data) {
  return request({
    url: '/effi/count_work',
    method: 'put',
    data: data
  })
}

// 删除工作角度
export function delCount_work(id) {
  return request({
    url: '/effi/count_work/' + id,
    method: 'delete'
  })
}
