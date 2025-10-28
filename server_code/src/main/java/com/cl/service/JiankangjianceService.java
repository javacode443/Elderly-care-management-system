package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.JiankangjianceEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.JiankangjianceView;


/**
 * 健康检测
 *
 * @author 
 * @email 
 * @date 2024-01-31 21:50:00
 */
public interface JiankangjianceService extends IService<JiankangjianceEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JiankangjianceView> selectListView(Wrapper<JiankangjianceEntity> wrapper);
   	
   	JiankangjianceView selectView(@Param("ew") Wrapper<JiankangjianceEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JiankangjianceEntity> wrapper);
   	

}

