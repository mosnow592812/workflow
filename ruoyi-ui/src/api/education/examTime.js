import request from '@/utils/request'

// 查询考试时间列表
export function listExamTime(query) {
  return request({
    url: '/education/examTime/list',
    method: 'get',
    params: query
  })
}

// 查询考试时间详细
export function getExamTime(id) {
  return request({
    url: '/education/examTime/' + id,
    method: 'get'
  })
}

// 新增考试时间
export function addExamTime(data) {
  return request({
    url: '/education/examTime',
    method: 'post',
    data: data
  })
}

// 修改考试时间
export function updateExamTime(data) {
  return request({
    url: '/education/examTime',
    method: 'put',
    data: data
  })
}

// 删除考试时间
export function delExamTime(id) {
  return request({
    url: '/education/examTime/' + id,
    method: 'delete'
  })
}
  // 获取科目ID
export function getExamTimeedu_subject_mojor() {
  return request({
    url: '/education/examTime/edu_subject_mojor/dict',
    method: 'get'
  })
}
