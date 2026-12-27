.PHONY: init build dev run
# Default target
.DEFAULT_GOAL := dev

# 初始化整个项目
init:
	$(MAKE) -C lib init

# VS Code Web 完整构建（包括核心 Bundle 和 web 平台打包）
build:
	$(MAKE) -C lib core-web-build

# 启动 Code Server Web 开发环境
dev:
	$(MAKE) -C lib dev

# 清理构建产物
clean:
	$(MAKE) -C lib clean

# 构建后运行
run:
	./lib/vscode-reh-web-linux-x64/bin/code-server-oss --verbose --server-base-path /app/code
