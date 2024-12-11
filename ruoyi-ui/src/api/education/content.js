import request from '@/utils/request'

// 查询内容文章列表
export function listContent(query) {
  return request({
    url: '/education/content/list',
    method: 'get',
    params: query
  })
}

// 查询内容文章详细
export function getContent(id) {
  return request({
    url: '/education/content/' + id,
    method: 'get'
  })
}

// 新增内容文章
export function addContent(data) {
  return request({
    url: '/education/content',
    method: 'post',
    data: data
  })
}

// 修改内容文章
export function updateContent(data) {
  return request({
    url: '/education/content',
    method: 'put',
    data: data
  })
}

// 删除内容文章
export function delContent(id) {
  return request({
    url: '/education/content/' + id,
    method: 'delete'
  })
}
  // 获取关联科目
export function getContentedu_subject_mojor() {
  return request({
    url: '/education/content/edu_subject_mojor/dict',
    method: 'get'
  })
}
