import request from '@/utils/request'

// 查询专业课程列表
export function listMojor(query) {
  return request({
    url: '/education/mojor/list',
    method: 'get',
    params: query
  })
}

// 查询专业课程详细
export function getMojor(id) {
  return request({
    url: '/education/mojor/' + id,
    method: 'get'
  })
}

// 新增专业课程
export function addMojor(data) {
  return request({
    url: '/education/mojor',
    method: 'post',
    data: data
  })
}

// 修改专业课程
export function updateMojor(data) {
  return request({
    url: '/education/mojor',
    method: 'put',
    data: data
  })
}

// 删除专业课程
export function delMojor(id) {
  return request({
    url: '/education/mojor/' + id,
    method: 'delete'
  })
}
