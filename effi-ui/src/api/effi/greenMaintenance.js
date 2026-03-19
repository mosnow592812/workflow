import request from '@/utils/request'

// 查询绿地养护月汇总（区域×工种×月份工作次数）
export function getGreenMaintenanceSummary(params) {
  return request({
    url: '/effi/greenMaintenance/summary',
    method: 'get',
    params
  })
}

// 查询某区域某月日历明细
export function getGreenMaintenanceDaily(params) {
  return request({
    url: '/effi/greenMaintenance/daily',
    method: 'get',
    params
  })
}
