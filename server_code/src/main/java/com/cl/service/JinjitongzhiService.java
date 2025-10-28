package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.JinjitongzhiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.JinjitongzhiView;


/**
 * 紧急通知
 *
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
public interface JinjitongzhiService extends IService<JinjitongzhiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JinjitongzhiView> selectListView(Wrapper<JinjitongzhiEntity> wrapper);
   	
   	JinjitongzhiView selectView(@Param("ew") Wrapper<JinjitongzhiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JinjitongzhiEntity> wrapper);
   	

}

