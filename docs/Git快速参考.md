# Git 快速参考命令

## 一、初始化（仅第一次）

```bash
# 1. 初始化仓库（如果还没有）
git init

# 2. 添加远程仓库
git remote add origin <你的仓库地址>

# 3. 创建并切换到自己的分支
git checkout -b member1-auth    # 成员1
# git checkout -b member2-product  # 成员2
# git checkout -b member3-shop     # 成员3
# git checkout -b member4-order     # 成员4

# 4. 首次提交
git add .
git commit -m "初始提交"
git push -u origin <你的分支名>
```

## 二、每日工作流程

### 开始工作前（每天必做）

```bash
# 1. 切换到自己的分支
git checkout member1-auth

# 2. 拉取main分支最新代码
git fetch origin main

# 3. 合并main到自己的分支
git merge origin/main

# 或者使用pull（推荐）
git pull origin main
```

### 开发过程中

```bash
# 1. 查看当前状态
git status

# 2. 查看修改的文件
git diff

# 3. 添加文件到暂存区
git add <文件名>
# 或添加所有修改
git add .

# 4. 提交代码（频繁提交）
git commit -m "feat: 添加权限过滤器"

# 5. 推送到远程
git push origin member1-auth
```

### 完成功能后合并到main

```bash
# 1. 确保自己的代码已提交
git status  # 应该显示 "working tree clean"

# 2. 切换到main分支
git checkout main

# 3. 拉取最新代码
git pull origin main

# 4. 合并自己的分支
git merge member1-auth

# 5. 解决冲突（如果有）
# 编辑冲突文件，删除冲突标记
# git add <冲突文件>
# git commit -m "fix: 解决合并冲突"

# 6. 推送到main
git push origin main

# 7. 切换回自己的分支继续工作
git checkout member1-auth
```

## 三、常用命令

### 查看信息

```bash
# 查看当前分支
git branch

# 查看所有分支（包括远程）
git branch -a

# 查看提交历史
git log
git log --oneline  # 简洁版

# 查看文件修改历史
git log <文件名>

# 查看当前状态
git status
```

### 撤销操作

```bash
# 撤销工作区的修改（未add）
git checkout -- <文件名>

# 撤销暂存区的修改（已add但未commit）
git reset HEAD <文件名>

# 撤销最后一次提交（保留修改）
git reset --soft HEAD~1

# 查看要撤销的内容
git diff HEAD
```

### 分支操作

```bash
# 创建新分支
git branch <分支名>

# 切换分支
git checkout <分支名>

# 创建并切换分支
git checkout -b <分支名>

# 删除分支
git branch -d <分支名>

# 强制删除分支
git branch -D <分支名>
```

## 四、处理冲突

### 当合并时出现冲突

```bash
# 1. Git会提示哪些文件有冲突
# 2. 打开冲突文件，会看到：
<<<<<<< HEAD
你的代码
=======
其他人的代码
>>>>>>> main

# 3. 手动编辑，保留需要的代码，删除冲突标记
# 4. 保存文件后
git add <冲突文件>
git commit -m "fix: 解决合并冲突"
```

## 五、紧急情况

### 需要临时保存当前工作

```bash
# 保存当前修改（不提交）
git stash

# 查看保存的修改
git stash list

# 恢复保存的修改
git stash pop
```

### 需要回退到某个版本

```bash
# 查看提交历史
git log --oneline

# 回退到指定提交（保留修改）
git reset --soft <commit-id>

# 回退到指定提交（不保留修改）
git reset --hard <commit-id>
```

## 六、最佳实践

1. **每天开始前**：`git pull origin main`
2. **频繁提交**：每完成一个小功能就提交
3. **提交信息清晰**：使用规范的commit message
4. **只修改自己的文件**：避免冲突
5. **修改共享文件前沟通**：在群里说明

## 七、提交信息模板

```
<type>: <简短描述>

[可选：详细说明]
```

**示例：**
```
feat: 添加权限过滤器功能

- 创建PermissionFilter类
- 在web.xml中配置过滤器
- 实现基于角色的权限拦截
```

## 八、遇到问题怎么办？

1. **查看Git帮助**
   ```bash
   git help <命令>
   ```

2. **查看状态**
   ```bash
   git status
   ```

3. **查看日志**
   ```bash
   git log --oneline
   ```

4. **在群里求助**：截图错误信息，大家一起解决

