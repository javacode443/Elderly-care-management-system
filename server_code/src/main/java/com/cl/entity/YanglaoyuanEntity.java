package com.cl.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 养老院
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-01-31 21:50:01
 */
@TableName("yanglaoyuan")
public class YanglaoyuanEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public YanglaoyuanEntity() {
		
	}
	
	public YanglaoyuanEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	/**
	 * 主键id
	 */
	@TableId
	private Long id;
	/**
	 * 养老院名称
	 */
					
	private String yanglaoyuanmingcheng;
	
	/**
	 * 图片
	 */
					
	private String tupian;
	
	/**
	 * 设施
	 */
					
	private String sheshi;
	
	/**
	 * 可容纳人数
	 */
					
	private Integer kerongnarenshu;
	
	/**
	 * 养老院详情
	 */
					
	private String yanglaoyuanxiangqing;
	
	/**
	 * 养老院地址
	 */
					
	private String yanglaoyuandizhi;
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：养老院名称
	 */
	public void setYanglaoyuanmingcheng(String yanglaoyuanmingcheng) {
		this.yanglaoyuanmingcheng = yanglaoyuanmingcheng;
	}
	/**
	 * 获取：养老院名称
	 */
	public String getYanglaoyuanmingcheng() {
		return yanglaoyuanmingcheng;
	}
	/**
	 * 设置：图片
	 */
	public void setTupian(String tupian) {
		this.tupian = tupian;
	}
	/**
	 * 获取：图片
	 */
	public String getTupian() {
		return tupian;
	}
	/**
	 * 设置：设施
	 */
	public void setSheshi(String sheshi) {
		this.sheshi = sheshi;
	}
	/**
	 * 获取：设施
	 */
	public String getSheshi() {
		return sheshi;
	}
	/**
	 * 设置：可容纳人数
	 */
	public void setKerongnarenshu(Integer kerongnarenshu) {
		this.kerongnarenshu = kerongnarenshu;
	}
	/**
	 * 获取：可容纳人数
	 */
	public Integer getKerongnarenshu() {
		return kerongnarenshu;
	}
	/**
	 * 设置：养老院详情
	 */
	public void setYanglaoyuanxiangqing(String yanglaoyuanxiangqing) {
		this.yanglaoyuanxiangqing = yanglaoyuanxiangqing;
	}
	/**
	 * 获取：养老院详情
	 */
	public String getYanglaoyuanxiangqing() {
		return yanglaoyuanxiangqing;
	}
	/**
	 * 设置：养老院地址
	 */
	public void setYanglaoyuandizhi(String yanglaoyuandizhi) {
		this.yanglaoyuandizhi = yanglaoyuandizhi;
	}
	/**
	 * 获取：养老院地址
	 */
	public String getYanglaoyuandizhi() {
		return yanglaoyuandizhi;
	}

}
