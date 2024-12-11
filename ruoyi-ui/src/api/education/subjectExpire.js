import request from '@/utils/request'

// 查询课程到期时间列表
export function listSubjectExpire(query) {
  return request({
    url: '/education/subjectExpire/list',
    method: 'get',
    params: query
  })
}

// 查询课程到期时间详细
export function getSubjectExpire(id) {
  return request({
    url: '/education/subjectExpire/' + id,
    method: 'get'
  })
}

// 新增课程到期时间
export function addSubjectExpire(data) {
  return request({
    url: '/education/subjectExpire',
    method: 'post',
    data: data
  })
}

// 修改课程到期时间
export function updateSubjectExpire(data) {
  return request({
    url: '/education/subjectExpire',
    method: 'put',
    data: data
  })
}

// 删除课程到期时间
export function delSubjectExpire(id) {
  return request({
    url: '/education/subjectExpire/' + id,
    method: 'delete'
  })
}
    // 获取会员
export function getSubjectExpireedu_member() {
  return request({
    url: '/education/subjectExpire/edu_member/dict',
    method: 'get'
  })
}
// 获取课程
export function getSubjectExpireedu_subject_mojor() {
  return request({
    url: '/education/subjectExpire/edu_subject_mojor/dict',
    method: 'get'
  })
}
