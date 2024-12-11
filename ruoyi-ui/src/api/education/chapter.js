import request from '@/utils/request'

// 查询章节知识点列表
export function listChapter(query) {
  return request({
    url: '/education/chapter/list',
    method: 'get',
    params: query
  })
}

// 查询章节知识点详细
export function getChapter(id) {
  return request({
    url: '/education/chapter/' + id,
    method: 'get'
  })
}

// 新增章节知识点
export function addChapter(data) {
  return request({
    url: '/education/chapter',
    method: 'post',
    data: data
  })
}

// 修改章节知识点
export function updateChapter(data) {
  return request({
    url: '/education/chapter',
    method: 'put',
    data: data
  })
}

// 删除章节知识点
export function delChapter(id) {
  return request({
    url: '/education/chapter/' + id,
    method: 'delete'
  })
}
  // 获取科目
export function getChapteredu_subject_mojor() {
  return request({
    url: '/education/chapter/edu_subject_mojor/dict',
    method: 'get'
  })
}
