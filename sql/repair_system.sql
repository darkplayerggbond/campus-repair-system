-- =============================================
-- 校园设备报修管理系统 - 数据库建表脚本
-- 数据库：repair_system（utf8mb4）
-- 说明：包含用户表、设备信息表、报修工单表
-- =============================================

CREATE DATABASE IF NOT EXISTS repair_system DEFAULT CHARACTER SET utf8mb4;
USE repair_system;

-- CREATE TABLE sys_user (
  user_id     BIGINT       NOT NULL AUTO_INCREMENT COMMENT '用户ID，主键，自动编号',
  username    VARCHAR(50)  NOT NULL COMMENT '登录账号',
  password    VARCHAR(100) NOT NULL COMMENT '登录密码',
  real_name   VARCHAR(50)  NOT NULL COMMENT '真实姓名',
  role        TINYINT      NOT NULL DEFAULT 1 COMMENT '角色：1报修人 2维修人员 3管理员',
  phone       VARCHAR(20)  DEFAULT NULL COMMENT '联系电话',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间，默认当前时间',
  PRIMARY KEY (user_id),
  UNIQUE KEY uk_username (username)  -- 登录账号不许重复
) COMMENT='用户表';

CREATE TABLE device_info (
  device_id   BIGINT       NOT NULL AUTO_INCREMENT COMMENT '设备ID，主键',
  device_name VARCHAR(100) NOT NULL COMMENT '设备名称',
  category    VARCHAR(50)  NOT NULL COMMENT '设备分类，如水电/网络/多媒体',
  area        VARCHAR(50)  NOT NULL COMMENT '所在区域，如一号教学楼',
  location    VARCHAR(100) DEFAULT NULL COMMENT '具体位置，如3层302室',
  status      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态：1正常 2维修中 3报废',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '登记时间',
  PRIMARY KEY (device_id)
) COMMENT='设备信息表';

CREATE TABLE repair_order (
  order_id    BIGINT       NOT NULL AUTO_INCREMENT COMMENT '工单ID，主键',
  user_id     BIGINT       NOT NULL COMMENT '报修人ID，对应sys_user表的user_id',
  device_id   BIGINT       NOT NULL COMMENT '设备ID，对应device_info表的device_id',
  fault_type  VARCHAR(50)  NOT NULL COMMENT '故障类型',
  description TEXT         COMMENT '故障描述',
  images      VARCHAR(500) DEFAULT NULL COMMENT '故障图片路径，多张用逗号分隔',
  status      TINYINT      NOT NULL DEFAULT 1 COMMENT '状态：1待审核 2已驳回 3待派单 4待接单 5维修中 6待验收 7已完成 8已关闭',
  create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '提交时间',
  update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间，数据一变自动刷新',
  PRIMARY KEY (order_id)
) COMMENT='报修工单表';