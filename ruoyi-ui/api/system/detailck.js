import request from '@/utils/request'

// 查询VIEW列表
export function listDetailck(query) {
  return request({
    url: '/system/detailck/list',
    method: 'get',
    params: query
  })
}

// 查询VIEW详细
export function getDetailck(messageId) {
  return request({
    url: '/system/detailck/' + messageId,
    method: 'get'
  })
}

// 新增VIEW
export function addDetailck(data) {
  return request({
    url: '/system/detailck',
    method: 'post',
    data: data
  })
}

// 修改VIEW
export function updateDetailck(data) {
  return request({
    url: '/system/detailck',
    method: 'put',
    data: data
  })
}

// 删除VIEW
export function delDetailck(messageId) {
  return request({
    url: '/system/detailck/' + messageId,
    method: 'delete'
  })
}
