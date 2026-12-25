# changmengfan.github.io

使用 **Julia + Franklin.jl** 构建的个人主页，部署于 GitHub Pages（`https://tsing-star.github.io/changmengfan.github.io/`）。

> 说明：GitHub 用户主页域名需与用户名一致（即 `tsing-star.github.io`）。仓库名 `changmengfan.github.io` 与用户名 `tsing-star` 不同，因此 GitHub 将其作为**项目站点**托管在 `https://tsing-star.github.io/changmengfan.github.io/`；站点配置 `prepath = "changmengfan.github.io"` 以保证所有链接正确。

## 目录结构

```text
.
├── src/                      # Franklin 站点源码
│   ├── config.md             # 全局站点变量（作者、标题、描述）
│   ├── utils.jl              # {{sechead}}、{{bloglist}} 等 Julia 辅助函数
│   ├── index.md              # 首页
│   ├── about.md / research.md / training.md / teaching.md / interests.md
│   ├── blog/                 # Julia 笔记（Markdown + 可执行代码块）
│   ├── _layout/              # head.html、header.html、foot.html
│   ├── _css/franklin.css     # 全站样式（明暗主题）
│   ├── _libs/theme.js        # 主题切换、中英文切换、移动端菜单
│   └── assets/favicon.svg
├── css/ libs/ assets/ *.html # Franklin 构建产物（GitHub Pages 直接托管）
└── .github/workflows/        # 自动构建部署工作流
```

## 本地预览与构建

```julia
using Pkg
Pkg.add("Franklin")
cd("src")
serve()          # 本地预览 http://localhost:8000
optimize(prerender=false, minify=false)   # 生成 src/__site/
```

把 `src/__site/` 的内容复制到仓库根目录，即得到当前 Pages 所托管的静态文件。

## 自定义内容

1. **个人信息**：修改 `src/config.md`、`src/_layout/header.html`、`src/_layout/foot.html` 中的姓名、GitHub 链接、单位与邮箱；当前均为占位内容。
2. **栏目文字**：直接编辑 `src/*.md`。
3. **新增笔记**：在 `src/blog/` 下新建 `.md`，在开头写上 `@def title`、`@def date`、`@def summary`（可选英文对应字段），列表会自动生成。
4. **可执行 Julia 代码块**：
   ````markdown
   ```julia:./code/myexample
   println("hello from Julia")
   ```
   \output{./code/myexample}
   ````
   构建时 Franklin 会真实执行代码并填入输出。

## 部署

仓库根目录已包含构建好的 `index.html` 等静态文件与 `.nojekyll`，因此 GitHub Pages 选择 **Deploy from a branch → main / (root)** 即可直接生效。修改 `src/` 后重新执行 `optimize()` 并同步 `__site/` 到根目录即可更新线上站点。
