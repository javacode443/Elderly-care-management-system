package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.YanglaoyuanDao;
import com.cl.entity.YanglaoyuanEntity;
import com.cl.service.YanglaoyuanService;
import com.cl.entity.view.YanglaoyuanView;

@Service("yanglaoyuanService")
public class YanglaoyuanServiceImpl extends ServiceImpl<YanglaoyuanDao, YanglaoyuanEntity> implements YanglaoyuanService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<YanglaoyuanEntity> page = this.selectPage(
                new Query<YanglaoyuanEntity>(params).getPage(),
                new EntityWrapper<YanglaoyuanEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<YanglaoyuanEntity> wrapper) {
		  Page<YanglaoyuanView> page =new Query<YanglaoyuanView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<YanglaoyuanView> selectListView(Wrapper<YanglaoyuanEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public YanglaoyuanView selectView(Wrapper<YanglaoyuanEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
