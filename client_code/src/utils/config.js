const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '紧急通知管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'紧急通知',
							url:'/index/jinjitongzhiList'
						},
					]
				},
				{
					name: '养老院管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'养老院',
							url:'/index/yanglaoyuanList'
						},
					]
				},
				{
					name: '新闻资讯管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'公告信息',
							url:'/index/newsList'
						},
					]
				},
				{
					name: '论坛交流',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'论坛交流',
							url:'/index/forumList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "基于JavaWeb的养老系统"
        } 
    }
}
export default config
