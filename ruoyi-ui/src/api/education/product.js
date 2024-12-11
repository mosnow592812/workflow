import request from '@/utils/request'

// 查询商品管理列表
export function listProduct(query) {
  return request({
    url: '/education/product/list',
    method: 'get',
    params: query
  })
}

// 查询商品管理详细
export function getProduct(id) {
  return request({
    url: '/education/product/' + id,
    method: 'get'
  })
}

// 新增商品管理
export function addProduct(data) {
  return request({
    url: '/education/product',
    method: 'post',
    data: data
  })
}

// 修改商品管理
export function updateProduct(data) {
  return request({
    url: '/education/product',
    method: 'put',
    data: data
  })
}

// 删除商品管理
export function delProduct(id) {
  return request({
    url: '/education/product/' + id,
    method: 'delete'
  })
}

// 获取科目
export function getProductedu_subject_mojor() {
  return request({
    url: '/education/product/edu_subject_mojor/dict',
    method: 'get'
  })
}

// 获取
export function getProductedu_question_paper_package(subId) {
  return request({
    url: `/education/product/edu_question_paper_package/dict/${subId}`,
    method: 'get'
  })
}
