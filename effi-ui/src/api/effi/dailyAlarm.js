import request from '@/utils/request'

// 查询日常告警汇总列表
export function listDailyAlarm(query) {
  return request({
    url: '/effi/dailyAlarm/list',
    method: 'get',
    params: query
  })
}
