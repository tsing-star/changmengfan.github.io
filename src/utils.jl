# Franklin 辅助函数：在 Markdown 中通过 {{...}} 调用
# 修改这里的函数即可自定义页面组件，无需改动布局文件。
using Dates

function _esc(s::AbstractString)
    s = replace(String(s), "&" => "&amp;")
    s = replace(s, "<" => "&lt;")
    s = replace(s, ">" => "&gt;")
    s = replace(s, "\"" => "&quot;")
    return replace(s, "'" => "&#39;")
end

"""
    {{sechead 标题 编号}}

生成与示例风格一致的「大标题 + 细横线 + 编号」章节头。
"""
function hfun_sechead(args)
    title = length(args) >= 1 ? _esc(args[1]) : ""
    num   = length(args) >= 2 ? _esc(args[2]) : ""
    en    = length(args) >= 3 ? _esc(args[3]) : ""
    enattr = isempty(en) ? "" : " data-en=\"$en\""
    return "<div class=\"sec-head\"><h2$enattr>$title</h2><span class=\"sec-rule\"></span><span class=\"sec-num\">$num</span></div>"
end

"""
    {{bloglist}}

自动读取 blog/ 目录下的 Markdown 文章元数据，生成卡片列表。
新增文章时只需在 blog/ 下新建 .md 并写上 @def title / date / summary。
"""
function hfun_bloglist()
    dir = joinpath(@__DIR__, "blog")
    isdir(dir) || return ""
    posts = String[]
    for f in readdir(dir)
        endswith(f, ".md") || continue
        f == "index.md" && continue
        path = joinpath(dir, f)
        txt  = read(path, String)
        stem = splitext(f)[1]

        grab(key) = begin
            m = match(Regex("^@def\\s+$key\\s*=\\s*\"([^\"]*)\"", "m"), txt)
            m === nothing ? "" : m.captures[1]
        end

        title      = grab("title")
        title_en   = grab("title_en")
        date       = grab("date")
        summary    = grab("summary")
        summary_en = grab("summary_en")
        isempty(title) && continue

        en_t = isempty(title_en) ? "" : " data-en=\"$(_esc(title_en))\""
        en_s = isempty(summary_en) ? "" : " data-en=\"$(_esc(summary_en))\""
        push!(posts, """<a class="card" href="/blog/$stem/"><div class="card-date">$(_esc(date))</div><div class="card-title"$en_t>$(_esc(title))</div><div class="card-desc"$en_s>$(_esc(summary))</div></a>""")
    end
    # 按日期倒序
    sort!(posts; by = p -> begin
        m = match(r"card-date\">([^<]*)<", p)
        m === nothing ? "" : m.captures[1]
    end, rev = true)
    return join(posts, "\n")
end

"""{{year}} 返回当前年份"""
hfun_year() = string(year(now()))
