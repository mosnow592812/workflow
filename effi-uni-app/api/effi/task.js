import request from '@/utils/request'
import upload from '@/utils/upload'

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

// 任务上传照片【员工】 data: { filePath, formData: { jobId, userId } }
export function uploadTaskPhoto(data) {
  return upload({
    url: '/effi/taskUserUpload/photo',
    filePath: data.filePath,
    name: data.name || 'file',
    formData: data.formData || {}
  })
}
