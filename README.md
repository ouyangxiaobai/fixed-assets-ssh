# 固定资产与领用管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/45843) · [GitHub](https://github.com/ouyangxiaobai/fixed-assets-ssh) · [Gitee](https://gitee.com/asdfasdasdfe/fixed-assets-ssh)

管理员登记资产、维护员工档案并跟踪个人领用。AddAssetsAction、AddPerAssetAction 和 BackZCAction 分别对应入账、分配和归还环节。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 系统登录

![系统登录](docs/1.jpeg)

### 资产查找

![资产查找](docs/2.jpeg)

### 信息登记

![信息登记](docs/3.jpeg)

### 操作记录

![操作记录](docs/4.jpeg)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 6 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE zc_db CHARACTER SET utf8mb4;
USE zc_db;
SOURCE schema.sql;
~~~

## 部署应用

在 IDE 中将 src 设为源码与资源目录、WebRoot 设为 Web 根目录。编辑 [Spring 配置](WebRoot/WEB-INF/applicationContext.xml) 的数据源地址、用户名和密码，检查 MySQL 驱动与 Hibernate 方言。通过 [首页入口](WebRoot/index.jsp) 核对默认跳转路径。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/gdzc`，访问 `http://localhost:8080/gdzc/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

新建一台测试设备并赋予唯一编号，分配给虚构员工后办理归还。对照资产查询与个人领用记录确认状态一致。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
antlr-2.7.6.jar
aopalliance.jar
asm-commons-2.2.3.jar
asm-util-2.2.3.jar
aspectjlib.jar
aspectjrt.jar
aspectjweaver.jar
c3p0-0.9.1.2.jar
cglib-nodep-2.1_3.jar
commons-attributes-api.jar
commons-attributes-compiler.jar
commons-beanutils-1.8.2.jar
commons-codec.jar
commons-collections-2.1.1.jar
commons-dbcp.jar
commons-digester-1.8.jar
commons-fileupload.jar
commons-httpclient.jar
commons-io.jar
commons-lang.jar
commons-logging-1.0.4.jar
commons-logging.jar
commons-pool.jar
commons-validator-1.3.1.jar
dom4j-1.6.1.jar
ehcache-1.2.3.jar
ejb3-persistence.jar
freemarker.jar
hibernate-annotations.jar
hibernate-commons-annotations.jar
hibernate-entitymanager.jar
hibernate-validator.jar
hibernate3.jar
iText-2.0.7.jar
jaas.jar
jasperreports-2.0.5.jar
javassist.jar
jaxen-1.1-beta-7.jar
jboss-archive-browsing.jar
jdbc2_0-stdext.jar
jotm.jar
jstl-1.2.jar
jta.jar
jxl.jar
log4j-1.2.11.jar
log4j-1.2.15.jar
mysqldriver.jar
persistence.jar
poi-3.0.1.jar
portlet-api.jar
spring-agent.jar
spring-aop.jar
spring-aspects.jar
spring-beans.jar
spring-context.jar
spring-core.jar
spring-jdbc.jar
spring-orm.jar
spring-tomcat-weaver.jar
spring-tx.jar
spring-web.jar
spring-webmvc-portlet.jar
spring-webmvc-struts.jar
spring-webmvc.jar
standard-1.1.2.jar
struts.jar
velocity-1.5.jar
velocity-tools-view-1.4.jar
xapool.jar
xerces-2.6.2.jar
xml-apis.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
