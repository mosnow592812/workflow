import request from '@/utils/request'

// 查询考试时间订阅列表
export function listSubscribe(query) {
  return request({
    url: '/education/subscribe/list',
    method: 'get',
    params: query
  })
}

// 查询考试时间订阅详细
export function getSubscribe(id) {
  return request({
    url: '/education/subscribe/' + id,
    method: 'get'
  })
}

// 新增考试时间订阅
export function addSubscribe(data) {
  return request({
    url: '/education/subscribe',
    method: 'post',
    data: data
  })
}

// 修改考试时间订阅
export function updateSubscribe(data) {
  return request({
    url: '/education/subscribe',
    method: 'put',
    data: data
  })
}

// 删除考试时间订阅
export function delSubscribe(id) {
  return request({
    url: '/education/subscribe/' + id,
    method: 'delete'
  })
}
      // 获取科目ID
export function getSubscribeedu_subject_mojor() {
  return request({
    url: '/education/subscribe/edu_subject_mojor/dict',
    method: 'get'
  })
}
// 获取会员ID
export function getSubscribeedu_member() {
  return request({
    url: '/education/subscribe/edu_member/dict',
    method: 'get'
  })
}
// 获取考试时间
export function getSubscribeedu_exam_time() {
  return request({
    url: '/education/subscribe/edu_exam_time/dict',
    method: 'get'
  })
}
