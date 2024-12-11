import request from '@/utils/request'

// 查询试题列表
export function listQuestionTest(query) {
  return request({
    url: '/education/questionTest/list',
    method: 'get',
    params: query
  })
}

// 查询试题详细
export function getQuestionTest(id) {
  return request({
    url: '/education/questionTest/' + id,
    method: 'get'
  })
}

// 新增试题
export function addQuestionTest(data) {
  return request({
    url: '/education/questionTest',
    method: 'post',
    data: data
  })
}

// 修改试题
export function updateQuestionTest(data) {
  return request({
    url: '/education/questionTest',
    method: 'put',
    data: data
  })
}

// 删除试题
export function delQuestionTest(id) {
  return request({
    url: '/education/questionTest/' + id,
    method: 'delete'
  })
}
// 获取科目
export function getQuestionTestedu_subject_mojor() {
  return request({
    url: '/education/questionTest/edu_subject_mojor/dict',
    method: 'get'
  })
}
// 获取科目知识点
export function getQuestionTestedu_subject_chapter(subId, pid) {
  return request({
    url: `/education/questionTest/edu_subject_chapter/dict/${subId}/${pid}`,
    method: 'get'
  })
}
