import request from '@/utils/request'

// 查询球迷留言列表
export function listMessagesck(query) {
  return request({
    url: '/system/messagesck/list',
    method: 'get',
    params: query
  })
}

// 查询球迷留言详细
export function getMessagesck(messageId) {
  return request({
    url: '/system/messagesck/' + messageId,
    method: 'get'
  })
}

// 新增球迷留言
export function addMessagesck(data) {
  return request({
    url: '/system/messagesck',
    method: 'post',
    data: data
  })
}

// 修改球迷留言
export function updateMessagesck(data) {
  return request({
    url: '/system/messagesck',
    method: 'put',
    data: data
  })
}

// 删除球迷留言
export function delMessagesck(messageId) {
  return request({
    url: '/system/messagesck/' + messageId,
    method: 'delete'
  })
}
