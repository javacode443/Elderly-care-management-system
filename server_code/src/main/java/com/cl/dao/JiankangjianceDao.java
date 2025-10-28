package com.cl.dao;

import com.cl.entity.JiankangjianceEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.JiankangjianceView;


/**
 * 健康检测
 * 
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
public interface JiankangjianceDao extends BaseMapper<JiankangjianceEntity> {
	
	List<JiankangjianceView> selectListView(@Param("ew") Wrapper<JiankangjianceEntity> wrapper);

	List<JiankangjianceView> selectListView(Pagination page,@Param("ew") Wrapper<JiankangjianceEntity> wrapper);
	
	JiankangjianceView selectView(@Param("ew") Wrapper<JiankangjianceEntity> wrapper);
	

}
