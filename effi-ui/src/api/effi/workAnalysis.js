import request from '@/utils/request'

// 查询员工工作分析列表
export function listWorkAnalysis(query) {
  return request({
    url: '/effi/workAnalysis/list',
    method: 'get',
    params: query
  })
}

// 按 imei + date 查询当天轨迹数据
export function getTrackByImeiDate(imei, date) {
  return request({
    url: '/effi/tra_data/track',
    method: 'get',
    params: { imei, date }
  })
}

