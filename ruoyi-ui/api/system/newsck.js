import request from '@/utils/request'

// 查询足球新闻公告列表
export function listNewsck(query) {
  return request({
    url: '/system/newsck/list',
    method: 'get',
    params: query
  })
}

// 查询足球新闻公告详细
export function getNewsck(newsId) {
  return request({
    url: '/system/newsck/' + newsId,
    method: 'get'
  })
}

// 新增足球新闻公告
export function addNewsck(data) {
  return request({
    url: '/system/newsck',
    method: 'post',
    data: data
  })
}

// 修改足球新闻公告
export function updateNewsck(data) {
  return request({
    url: '/system/newsck',
    method: 'put',
    data: data
  })
}

// 删除足球新闻公告
export function delNewsck(newsId) {
  return request({
    url: '/system/newsck/' + newsId,
    method: 'delete'
  })
}
