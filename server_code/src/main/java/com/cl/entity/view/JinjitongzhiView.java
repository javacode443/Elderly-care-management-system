package com.cl.entity.view;

import com.cl.entity.JinjitongzhiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.cl.utils.EncryptUtil;
 

/**
 * 紧急通知
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
@TableName("jinjitongzhi")
public class JinjitongzhiView  extends JinjitongzhiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public JinjitongzhiView(){
	}
 
 	public JinjitongzhiView(JinjitongzhiEntity jinjitongzhiEntity){
 	try {
			BeanUtils.copyProperties(this, jinjitongzhiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
