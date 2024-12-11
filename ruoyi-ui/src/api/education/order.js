import request from '@/utils/request'

// 查询订单列表
export function listOrder(query) {
  return request({
    url: '/education/order/list',
    method: 'get',
    params: query
  })
}

// 查询订单详细
export function getOrder(id) {
  return request({
    url: '/education/order/' + id,
    method: 'get'
  })
}

// 新增订单
export function addOrder(data) {
  return request({
    url: '/education/order',
    method: 'post',
    data: data
  })
}

// 修改订单
export function updateOrder(data) {
  return request({
    url: '/education/order',
    method: 'put',
    data: data
  })
}

// 删除订单
export function delOrder(id) {
  return request({
    url: '/education/order/' + id,
    method: 'delete'
  })
}
    // 获取会员
export function getOrderedu_member() {
  return request({
    url: '/education/order/edu_member/dict',
    method: 'get'
  })
}
// 获取课程
export function getOrderedu_subject_mojor() {
  return request({
    url: '/education/order/edu_subject_mojor/dict',
    method: 'get'
  })
}
// 获取课程
export function getProductBySubId(subId) {
  return request({
    url: `/education/order/edu_product/dict/${subId}`,
    method: 'get'
  })
}
