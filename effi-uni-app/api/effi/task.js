import request from '@/utils/request'
import upload from '@/utils/upload'

// 查询任务列表【普通员工 - 被分配的任务】
export function queryTaskList(data) {
  return request({
    url: '/effi/task/queryOwnList',
    method: 'get',
	data: data
  })
}
// 查询任务列表2
export function queryTaskList2(userId) {
  return request({
    url: '/effi/task/queryOwnUnFinshList/' + userId,
    method: 'get'
  })
}

// 查询巡检列表【巡检员绑定围栏内待巡检任务】
export function queryTaskList1(data) {
  return request({
    url: '/effi/task/queryAllTask',
    method: 'get',
	data: data
  })
}

export function queryInspectList(userId) {
  return request({
    url: '/effi/task/queryInspectList/' + userId,
    method: 'get'
  })
}

// 查询待整改列表【当前员工被要求返工的任务】
export function queryReworkList(userId) {
  return request({
    url: '/effi/task/queryReworkList/' + userId,
    method: 'get'
  })
}

// 查询整改列表【巡检员要求返工的所有任务】
export function queryAllReworkList(userId) {
  return request({
    url: '/effi/task/queryAllReworkList/' + userId,
    method: 'get'
  })
}

// 开始工作【更新 effi_task_user 的 start_time】
export function startWork(data) {
  return request({
    url: '/effi/taskUserJob/startWork',
    method: 'put',
    data: data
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

// 任务上传照片【员工，单张】 data: { filePath, formData: { jobId, userId } }
export function uploadTaskPhoto(data) {
  return upload({
    url: '/effi/taskUserUpload/photo',
    filePath: data.filePath,
    name: data.name || 'file',
    formData: data.formData || {}
  })
}

// 提交工作照片完成，将 effi_task_user status 更新为 3（待巡检）或 4（进行中）
// data: { jobId, userId, remark: '1' 或 '2'（uploadRound） }
export function submitTaskPhotos(data) {
  return request({
    url: '/effi/taskUserUpload/submit',
    method: 'put',
    data: data
  })
}

// 查询任务上传照片列表（按 round 分组）
// params: { jobId, userId }
export function getTaskPhotos(params) {
  return request({
    url: '/effi/taskUserUpload/photos',
    method: 'get',
    params: params
  })
}

