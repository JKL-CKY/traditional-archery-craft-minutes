# 弓道纪要 - 传统弓箭制作工艺传承平台

## 项目简介

弓道纪要是一个针对传统弓箭制作工艺传承的全栈应用，旨在记录、保护和传承中国传统弓箭制作技艺。

## 技术栈

### 后端
- **FastAPI** - 高性能Python Web框架
- **librosa** - 音频处理，保留木工坊环境声底
- **Whisper (OpenAI)** - 语音转写口传知识
- **pyannote.audio** - 说话人分离，标记不同流派匠人
- **OpenAI API** - 生成工艺档案摘要
- **SQLAlchemy** - ORM数据库操作
- **SQLite** - 数据库

### 前端
- **React 18** - 用户界面框架
- **TypeScript** - 类型安全
- **Tailwind CSS** - 样式框架
- **React Router** - 路由管理
- **Axios** - HTTP客户端

## 功能模块

### 1. 角弓拆解图
- 交互式角弓结构分解展示
- 各部件详细说明
- 传统工艺标注

### 2. 木材纹理库
- 多种制弓木材纹理展示
- 木材特性说明
- 适用部位推荐

### 3. 手艺人交流
- 实时交流平台
- 流派区分标记
- 工艺问答

### 4. 音频处理模块
- 环境声底保留
- 口传知识转写
- 匠人身份标记

### 5. 工艺档案生成
- AI智能摘要
- 图文并茂的档案
- 邮件发送至非遗保护中心

## 项目结构

```
auto104/
├── backend/           # 后端FastAPI应用
│   ├── app/
│   │   ├── main.py
│   │   ├── models.py
│   │   ├── schemas.py
│   │   ├── database.py
│   │   ├── api/
│   │   └── services/
│   ├── requirements.txt
│   └── Dockerfile
├── frontend/          # 前端React应用
│   ├── src/
│   ├── public/
│   ├── package.json
│   └── Dockerfile
└── docker-compose.yml
```
