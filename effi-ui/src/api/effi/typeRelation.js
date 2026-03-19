import request from '@/utils/request'

// 查询工种关联关系列表
export function listTypeRelation(query) {
  return request({
    url: '/effi/type_relation/list',
    method: 'get',
    params: query
  })
}

// 查询工种关联关系详细
export function getTypeRelation(id) {
  return request({
    url: '/effi/type_relation/' + id,
    method: 'get'
  })
}

// 新增工种关联关系
export function addTypeRelation(data) {
  return request({
    url: '/effi/type_relation',
    method: 'post',
    data: data
  })
}

// 修改工种关联关系
export function updateTypeRelation(data) {
  return request({
    url: '/effi/type_relation',
    method: 'put',
    data: data
  })
}

// 删除工种关联关系
export function delTypeRelation(id) {
  return request({
    url: '/effi/type_relation/' + id,
    method: 'delete'
  })
}

// 批量绑定工种
export function batchBindTypes(data) {
  return request({
    url: '/effi/type_relation/batchBind',
    method: 'post',
    params: data
  })
}

// 查询某个工种的所有关联关系
export function listByType(typeId) {
  return request({
    url: `/effi/type_relation/listByType/${typeId}`,
    method: 'get'
  })
}

// 导出工种关联关系
export function exportTypeRelation(query) {
  return request({
    url: '/effi/type_relation/export',
    method: 'post',
    params: query
  })
}
