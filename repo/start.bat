@echo off
echo ========================================
echo    弓道纪要 - 启动脚本
echo ========================================
echo.

echo [1/3] 检查 Docker 是否运行...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未检测到 Docker，请先安装并启动 Docker Desktop
    pause
    exit /b 1
)

echo [2/3] 检查环境变量配置...
if not exist .env (
    echo 警告: 未找到 .env 文件，正在从 .env.example 创建...
    copy .env.example .env
    echo 请编辑 .env 文件配置 API 密钥后重新启动
    echo.
    echo 需要配置的内容:
    echo   - OPENAI_API_KEY: OpenAI API 密钥
    echo   - PYANNOTE_AUTH_TOKEN: Pyannote 认证令牌
    echo   - SMTP 相关配置: 用于发送邮件
    echo.
)

echo [3/3] 启动 Docker 容器...
docker-compose up -d --build

echo.
echo ========================================
echo    启动完成！
echo ========================================
echo.
echo 前端地址: http://localhost:3000
echo 后端API:  http://localhost:8000
echo API文档:  http://localhost:8000/docs
echo.
echo 如需停止服务，请运行: stop.bat
echo.
pause
