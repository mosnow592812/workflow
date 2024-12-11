import request from '@/utils/request'

// 查询试题分数设置列表
export function listSetquestion(query) {
  return request({
    url: '/education/setquestion/list',
    method: 'get',
    params: query
  })
}

// 查询试题分数设置详细
export function getSetquestion(id) {
  return request({
    url: '/education/setquestion/' + id,
    method: 'get'
  })
}

// 新增试题分数设置
export function addSetquestion(data) {
  return request({
    url: '/education/setquestion',
    method: 'post',
    data: data
  })
}

// 修改试题分数设置
export function updateSetquestion(data) {
  return request({
    url: '/education/setquestion',
    method: 'put',
    data: data
  })
}

// 删除试题分数设置
export function delSetquestion(id) {
  return request({
    url: '/education/setquestion/' + id,
    method: 'delete'
  })
}
  // 获取科目
export function getSetquestionedu_subject_mojor() {
  return request({
    url: '/education/setquestion/edu_subject_mojor/dict',
    method: 'get'
  })
}
