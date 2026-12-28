# 开发流程

## 1、编译依赖
  ```bash
  sudo apt-get install build-essential g++ libx11-dev libxkbfile-dev libsecret-1-dev libkrb5-dev python-is-python3
  ```
## 2、拉取源码

### 一次性拉取（推荐）

- 克隆主仓库并递归拉取所有子模块：

  ```bash
  git clone --recurse-submodules https://github.com/ctllo-bit/Fygo_Vscode
  ```

### 克隆后，一次性拉取所有子模块

- 克隆主仓库：

  ```bash
  git clone https://github.com/ctllo-bit/Fygo_Vscode
  ```

- 初始化并递归拉取所有子模块：

  ```bash
  git submodule update --init --recursive
  ```

## 3、初始化并运行
- 初始化项目pnpm：

  ```bash
  cd Fygo_Vscode && make init
  ```
- 编译生成 Web-server：

  ```bash
  make build
  ```

# Quilt 补丁栈管理
- patches：上游适配与修复。
- patches_fygo：Fygo 自己的功能和定制。

## 上游补丁栈
  ```bash
  make push
  make pop
  ./scripts/quilt-upstream.sh new xxx
  ./scripts/quilt-upstream.sh add xxx
  ./scripts/quilt-upstream.sh refresh
  ```
## Fygo 补丁栈
  ```bash
  make fy-push
  make fy-pop
  ./scripts/quilt-fygo.sh new xxx
  ./scripts/quilt-fygo.sh add xxx
  ./scripts/quilt-fygo.sh refresh
  ```