import request from '@/utils/request'

export function getDashboardAll() {
  return request({
    url: '/system/dashboard/all',
    method: 'get',
    headers: { isToken: false }
  })
}

export function getStatistics() {
  return request({
    url: '/system/dashboard/statistics',
    method: 'get',
    headers: { isToken: false }
  })
}

export function getRankings() {
  return request({
    url: '/system/dashboard/rankings',
    method: 'get',
    headers: { isToken: false }
  })
}

export function getTopScorers() {
  return request({
    url: '/system/dashboard/topScorers',
    method: 'get',
    headers: { isToken: false }
  })
}

export function getRecentMatches() {
  return request({
    url: '/system/dashboard/recentMatches',
    method: 'get',
    headers: { isToken: false }
  })
}

export function getAnnouncements() {
  return request({
    url: '/system/dashboard/announcements',
    method: 'get',
    headers: { isToken: false }
  })
}
