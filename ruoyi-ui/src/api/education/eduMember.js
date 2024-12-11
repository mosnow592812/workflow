import request from '@/utils/request'

// 查询题库会员列表
export function listEduMember(query) {
  return request({
    url: '/education/eduMember/list',
    method: 'get',
    params: query
  })
}

// 查询题库会员详细
export function getEduMember(id) {
  return request({
    url: '/education/eduMember/' + id,
    method: 'get'
  })
}

// 新增题库会员
export function addEduMember(data) {
  return request({
    url: '/education/eduMember',
    method: 'post',
    data: data
  })
}

// 修改题库会员
export function updateEduMember(data) {
  return request({
    url: '/education/eduMember',
    method: 'put',
    data: data
  })
}

// 删除题库会员
export function delEduMember(id) {
  return request({
    url: '/education/eduMember/' + id,
    method: 'delete'
  })
}
