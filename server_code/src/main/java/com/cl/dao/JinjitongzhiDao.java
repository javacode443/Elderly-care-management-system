package com.cl.dao;

import com.cl.entity.JinjitongzhiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.JinjitongzhiView;


/**
 * 紧急通知
 * 
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
public interface JinjitongzhiDao extends BaseMapper<JinjitongzhiEntity> {
	
	List<JinjitongzhiView> selectListView(@Param("ew") Wrapper<JinjitongzhiEntity> wrapper);

	List<JinjitongzhiView> selectListView(Pagination page,@Param("ew") Wrapper<JinjitongzhiEntity> wrapper);
	
	JinjitongzhiView selectView(@Param("ew") Wrapper<JinjitongzhiEntity> wrapper);
	

}
