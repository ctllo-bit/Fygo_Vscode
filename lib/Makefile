PNPM    ?= pnpm
# 内层：VS Code 构建管理
VSCODE_DIR := vscode

# 安装 VS Code 依赖
init:
	cd $(VSCODE_DIR) && $(PNPM) install

# 启动 Code Server Web 开发环境
dev:
	cd $(VSCODE_DIR) && ./scripts/code-server.sh --launch

# 清理构建产物
clean:
	rm -rf vscode-reh-web-linux-x64

# VS Code Web 完整构建（包括核心 Bundle 和 web 平台打包）
core-web-build:
	cd $(VSCODE_DIR) && $(PNPM) run gulp vscode-reh-web-linux-x64-min

# 仅核心 Bundle
core-web-bundle-next:
	cd $(VSCODE_DIR) && node build/next/index.ts bundle --minify --nls --mangle-privates --target server-web --out out-vscode-reh-web-min

# 仅执行 Web 平台打包（要求已有所需前置产物）
core-web-package:
	cd $(VSCODE_DIR) && $(PNPM) run gulp vscode-reh-web-linux-x64-min-ci
