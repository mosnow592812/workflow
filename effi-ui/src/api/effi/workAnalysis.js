import request from '@/utils/request'

// 查询员工工作分析列表
export function listWorkAnalysis(query) {
  return request({
    url: '/effi/workAnalysis/list',
    method: 'get',
    params: query
  })
}
