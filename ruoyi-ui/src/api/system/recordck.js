import request from '@/utils/request'

// 查询转会记录列表
export function listRecordck(query) {
  return request({
    url: '/system/recordck/list',
    method: 'get',
    params: query
  })
}

// 查询转会记录详细
export function getRecordck(transferId) {
  return request({
    url: '/system/recordck/' + transferId,
    method: 'get'
  })
}

// 新增转会记录
export function addRecordck(data) {
  return request({
    url: '/system/recordck',
    method: 'post',
    data: data
  })
}

// 修改转会记录
export function updateRecordck(data) {
  return request({
    url: '/system/recordck',
    method: 'put',
    data: data
  })
}

// 删除转会记录
export function delRecordck(transferId) {
  return request({
    url: '/system/recordck/' + transferId,
    method: 'delete'
  })
}
