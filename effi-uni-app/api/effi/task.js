import request from '@/utils/request'

// 查询任务列表【普通员工】
export function queryTaskList(userId) {
  return request({
    url: '/effi/task/queryOwnList/' + userId,
    method: 'get'
  })
}
// 查询巡检员任务
export function queryTaskList1(userId) {
  return request({
    url: '/effi/task/queryAllTask/' + userId,
    method: 'get'
  })
}

// 更新任务状态【返工-2、完成-1】 { jobId:'', userId: '', status: 1 }
export function updateTaskStatus(data) {
  return request({
    url: '/effi/taskUserJob',
    method: 'put',
	data: data
  })
}

// 任务上传照片【员工】
export function uploadAvatar(data) {
  return upload({
    url: '/effi/taskUserUpload',
    method: 'post',
	data: data
  })
}
