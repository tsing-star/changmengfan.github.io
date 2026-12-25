@def title = "关于 · 常梦凡"

{{sechead "关于" 01 "About"}}

~~~
<p class="sec-sub" data-en="A short bio — replace this placeholder with your own background.">简短自我介绍（占位内容，请按个人情况修改）。</p>
~~~

<p data-en="Hello, I'm Chang Mengfan. I build this site with Julia's Franklin.jl to organize my teaching material, research notes and Julia experiments. Every Julia code block is executed when the site is built, so the outputs you read are reproducible.">你好，我是常梦凡。我用 Julia 的 Franklin.jl 搭建这个站点，用来整理教学材料、研究笔记与 Julia 实验。站内的 Julia 代码块在构建时真实执行，保证所见输出可复现。</p>

~~~
<div class="info-grid">
  <div class="info-box">
    <h3 data-en="Focus">关注方向</h3>
    <p data-en="Data analysis, computational methods, reproducible teaching.">数据分析、计算方法、可复现教学。</p>
  </div>
  <div class="info-box">
    <h3 data-en="Stack">技术栈</h3>
    <p>Julia · Franklin.jl · Git · GitHub Pages</p>
  </div>
  <div class="info-box">
    <h3 data-en="Contact">联系方式</h3>
    <p data-en="Reach out via GitHub issues or the footer link below.">通过 GitHub issue 或页脚链接联系。</p>
  </div>
</div>
~~~

## 如何定制本页

1. 编辑 src/about.md 中的文字，替换占位介绍。
2. 修改 src/_layout/header.html 与 src/_layout/foot.html 中的 GitHub 链接、单位、邮箱。
3. 修改 src/config.md 的 author、website_title、website_descr。
4. 在 src/blog/ 下新增 .md 文件即可自动出现在笔记列表。

~~~
<a class="back-link" href="/" data-en="← Back to Home">← 返回首页</a>
~~~
