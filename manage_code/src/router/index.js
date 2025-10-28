	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import forum from '@/views/forum/list'
	import yinshifenxi from '@/views/yinshifenxi/list'
	import jiankangjianyi from '@/views/jiankangjianyi/list'
	import laoren from '@/views/laoren/list'
	import yinshijilu from '@/views/yinshijilu/list'
	import jiankangjiance from '@/views/jiankangjiance/list'
	import yanglaoyuan from '@/views/yanglaoyuan/list'
	import config from '@/views/config/list'
	import users from '@/views/users/list'
	import yinshitixing from '@/views/yinshitixing/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/news',
			name: '公告信息',
			component: news
		}
		,{
			path: '/forum',
			name: '我的发布',
			component: forum
		}
		,{
			path: '/yinshifenxi',
			name: '饮食分析',
			component: yinshifenxi
		}
		,{
			path: '/jiankangjianyi',
			name: '健康建议',
			component: jiankangjianyi
		}
		,{
			path: '/laoren',
			name: '老人',
			component: laoren
		}
		,{
			path: '/yinshijilu',
			name: '饮食记录',
			component: yinshijilu
		}
		,{
			path: '/jiankangjiance',
			name: '健康检测',
			component: jiankangjiance
		}
		,{
			path: '/yanglaoyuan',
			name: '养老院',
			component: yanglaoyuan
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		,{
			path: '/yinshitixing',
			name: '饮食提醒',
			component: yinshitixing
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
