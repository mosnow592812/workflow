import request from '@/utils/request'

// 查询套卷管理列表
export function listPaperPackage(query) {
  return request({
    url: '/education/paperPackage/list',
    method: 'get',
    params: query
  })
}

// 查询套卷管理详细
export function getPaperPackage(id) {
  return request({
    url: '/education/paperPackage/' + id,
    method: 'get'
  })
}

// 新增套卷管理
export function addPaperPackage(data) {
  return request({
    url: '/education/paperPackage',
    method: 'post',
    data: data
  })
}

// 修改套卷管理
export function updatePaperPackage(data) {
  return request({
    url: '/education/paperPackage',
    method: 'put',
    data: data
  })
}

// 删除套卷管理
export function delPaperPackage(id) {
  return request({
    url: '/education/paperPackage/' + id,
    method: 'delete'
  })
}
    // 获取课程
export function getPaperPackageedu_subject_mojor() {
  return request({
    url: '/education/paperPackage/edu_subject_mojor/dict',
    method: 'get'
  })
}
// 获取试卷关联
export function getPaperPackageedu_question_paper() {
  return request({
    url: '/education/paperPackage/edu_question_paper/dict',
    method: 'get'
  })
}
