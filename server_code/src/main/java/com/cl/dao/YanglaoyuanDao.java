package com.cl.dao;

import com.cl.entity.YanglaoyuanEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.YanglaoyuanView;


/**
 * 养老院
 * 
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
public interface YanglaoyuanDao extends BaseMapper<YanglaoyuanEntity> {
	
	List<YanglaoyuanView> selectListView(@Param("ew") Wrapper<YanglaoyuanEntity> wrapper);

	List<YanglaoyuanView> selectListView(Pagination page,@Param("ew") Wrapper<YanglaoyuanEntity> wrapper);
	
	YanglaoyuanView selectView(@Param("ew") Wrapper<YanglaoyuanEntity> wrapper);
	

}
