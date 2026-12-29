# HauThesis

> **H**uai'**a**n **U**niversity **T**hesis LaTeX Template
>
> 淮安大学本科毕业设计（论文）全流程材料 LaTeX 模板套件
>
> 版本：2.0.1（2027-01-01）

[![License](https://img.shields.io/badge/license-LPPL%201.3c-blue.svg)](https://www.latex-project.org/lppl/lppl-1-3c/)
[![Engine](https://img.shields.io/badge/engine-XeLaTeX-orange.svg)](https://tug.org/xetex/)
[![TeX Live](https://img.shields.io/badge/TeX%20Live-2023%2B-green.svg)](https://www.tug.org/texlive/)

完整说明书：[src/hauthesis.pdf](src/hauthesis.pdf) · [docs/hauthesis.pdf](docs/hauthesis.pdf)

> English overview: [scroll down ↓](#english)

---

## 简介

**HauThesis** 是一套面向淮安大学本科毕业设计（论文）全流程材料的 LaTeX 模板套件。它依据学校本科毕业设计（论文）撰写规范及配套 Word 模板编写，既复现学位论文的页面设置、字号字体、行距、标题层级、页眉页脚、图表与公式编号、参考文献著录等格式，也覆盖胶装封面、前期工作材料封面、选题审题表、任务书、开题报告、开题答辩记录、外文资料翻译、中期检查表、评语、评分表以及毕业答辩记录表等工作材料的版式与填写字段。

套件共包含 15 个可独立编译的模板：1 个学位论文模板（文档类 `hauthesis`）和 14 个工作材料模板。全部文档类与说明书源码统一收录在 [src/hauthesis.dtx](src/hauthesis.dtx) 中，由 [src/hauthesis.ins](src/hauthesis.ins) 解包生成；根目录提供 `Makefile`、`make.bat`、`latexmkrc` 与 VS Code 的 LaTeX Workshop 配置。

完整的使用方法、各模板字段说明和实现细节见说明书 [src/hauthesis.pdf](src/hauthesis.pdf)。

> 规范若有修订，请以教务处发布的最新版本为准。

## 特性

- **全流程覆盖**：从胶装封面、前期工作材料、开题、中期检查到评语、评分与毕业答辩，再到学位论文主文档，共 15 个模板。
- **版式复现**：学位论文模板按学校撰写规范设置页面、字体字号、行距、标题层级、页眉页脚、图表公式编号和参考文献著录等。
- **材料表单**：工作材料模板使用 `tabularray`、`longtblr`、`tcolorbox` 等复现 Word 表格、跨页记录框和固定版面。
- **自动处理**：多项勾选栏根据字母宏自动打勾；评分表支持读取 Excel/CSV 分值并自动汇总；答辩记录框在内容较多时可自动续页。
- **签名图片**：多数模板支持一至两张签名图片，可按需切换为文字或留空。
- **统一源码**：全部 15 个文档类与说明书集中在单个 `src/hauthesis.dtx` 中，由 `src/hauthesis.ins` 解包。
- **多种构建方式**：提供根目录 `Makefile`、Windows `make.bat`、各目录 `build.bat` 以及 `latexmk` 直接调用，并预置 VS Code 编译配方。

## 模板一览

`templates/` 下的每个子目录都是一个可独立编译的模板，每个目录顶层都有一个主 `.tex` 入口：

| 模板目录 | 入口 `.tex` | 输出 PDF | 说明 |
|---|---|---|---|
| `S-0_binding-cover` | `hauthesis-binding-cover.tex` | `hauthesis-binding-cover.pdf` | 胶装封面 |
| `S-1_prework` | `hauthesis-prework.tex` | `hauthesis-prework.pdf` | 前期工作材料封面 |
| `S-1-1_topic-review` | `hauthesis-topic-review.tex` | `hauthesis-topic-review.pdf` | 选题审题表 |
| `S-1-2_taskbook` | `hauthesis-taskbook.tex` | `hauthesis-taskbook.pdf` | 任务书 |
| `S-1-3_proposal` | `hauthesis-proposal.tex` | `hauthesis-proposal.pdf` | 开题报告 |
| `S-1-4_proposal-defense` | `hauthesis-proposal-defense.tex` | `hauthesis-proposal-defense.pdf` | 开题答辩记录表 |
| `S-1-5_translation` | `hauthesis-translation.tex` | `hauthesis-translation.pdf` | 外文资料翻译 |
| `S-1-6_midterm-check` | `hauthesis-midterm-check.tex` | `hauthesis-midterm-check.pdf` | 中期检查表 |
| `S-2_thesis` | `main.tex` | `main.pdf` | 主论文，需要 Biber |
| `S-2-1-1_supervisor-review` | `hauthesis-supervisor-review.tex` | `hauthesis-supervisor-review.pdf` | 指导老师评语 |
| `S-2-1-2_review-defense-comments` | `hauthesis-review-defense-comments.tex` | `hauthesis-review-defense-comments.pdf` | 评阅评语、答辩小组评语 |
| `S-2-2-1_supervisor-score` | `hauthesis-supervisor-score.tex` | `hauthesis-supervisor-score.pdf` | 指导教师评分表 |
| `S-2-2-2_review-defense-score` | `hauthesis-review-defense-score.tex` | `hauthesis-review-defense-score.pdf` | 评阅和答辩评分表 |
| `S-2-2-3_defense-score` | `hauthesis-defense-score.tex` | `hauthesis-defense-score.pdf` | 毕业答辩评分表 |
| `S-2-3_defense-record` | `hauthesis-defense-record.tex` | `hauthesis-defense-record.pdf` | 毕业答辩记录表 |

每个模板目录中已经放有对应 `.cls`，无需先解包 dtx 即可直接编译。

## 环境要求

| 项 | 要求 |
|---|---|
| TeX 发行版 | 建议 TeX Live 2023 或更高；本项目在 TeX Live 2026 下开发与验证 |
| 编译引擎 | **XeLaTeX**（必须，不支持 pdfLaTeX） |
| 参考文献 | **biber**（仅主论文模板 `S-2_thesis` 需要） |
| 索引 | **makeindex**（编译说明书时需要） |
| 自动化 | **latexmk**（使用根目录脚本构建模板时需要） |
| 可选 | GNU Make（使用 `Makefile` 时需要）；PowerShell（Windows 下清理脚本使用） |

`PATH` 中需能找到 `latex`、`xelatex`、`biber`、`makeindex`、`latexmk` 等命令。其他 TeX 发行版一般也可使用，但宏包需完整，且未经充分测试。

### 字体

模板主要使用以下字体：

- Times New Roman
- SimSun（宋体）
- KaiTi（楷体）
- SimHei（黑体）

学位论文文档类 `hauthesis` 提供 `windows`、`macos`、`linux`、`none` 字体选项，可在不同系统间切换。当前 14 个工作材料模板的文档类直接调用 SimSun、KaiTi、SimHei，在非 Windows 环境编译前需确保这些字体可用或已通过字体配置映射。

## 获取模板

### 从 CTAN / TeX Live 安装

本模板已发布到 CTAN，包名为 `hauthesis`。安装、更新和查看说明书：

```bat
tlmgr install hauthesis
tlmgr update hauthesis
texdoc hauthesis
```

MiKTeX 用户可在 MiKTeX Console 中安装或更新 `hauthesis`。

### 从项目仓库获取

本项目以源码形式提供，不依赖系统级安装：

- 从项目仓库 <https://github.com/shxuanc/hauthesis> 下载或克隆源码；
- 如为压缩包，解压后进入包含本 README 的项目根目录；
- 保持 `src/`、`templates/` 以及根目录脚本与配置文件的结构完整，即可直接编译。

各模板目录中已包含对应 `.cls` 与已编译的 PDF，`src/` 中包含文档类源码、解包脚本、说明书及 `dtx-style.sty`；`src/` 下的 `.cls` 可按需通过解包流程生成。模板不需要安装到系统目录，直接在项目目录内编译即可。

> **CTAN 归档与 GitHub 仓库的差异**：CTAN 归档按 CTAN 规范不包含由 `hauthesis.ins` 生成的 `.cls`/`.sty` 文件，也不包含编译后的模板 PDF 和仓库/模板构建脚本；安装时类文件由归档中的 `source/hauthesis.ins` 生成，示例源码位于 `doc/templates/`。GitHub 仓库中的 `templates/` 目录则包含预生成的 `.cls`、已编译 PDF 和各模板的 `build.bat`。

## 快速开始

每个模板目录已经带有对应的 `.cls` 与已编译的 PDF，直接修改入口 `.tex` 即可开始写作或填写材料；只有改动 `src/hauthesis.dtx` 后，才需要重新解包并同步类文件。

以胶装封面为例，在 Windows 下进入模板目录运行：

```bat
cd templates\S-0_binding-cover
build.bat
```

在项目根目录也可以统一调用：

```bat
:: 编译单个模板
make.bat S-0_binding-cover

:: 编译主论文
make.bat S-2_thesis

:: 解包 → 同步 cls → 编译说明书 → 编译全部模板
make.bat
```

使用 GNU Make 时，对应命令为：

```bat
make S-0_binding-cover
make S-2_thesis
make all
```

修改了 `src/hauthesis.dtx` 后，建议直接运行根目录的 `make.bat`（无参数），它会重新解包并把类文件复制到各模板目录。编译结果位于各模板目录下的 PDF，主论文输出为 `templates/S-2_thesis/main.pdf`。更详细的编译方式见后文各节。

## 项目结构

| 路径 | 用途 |
|---|---|
| `src/hauthesis.dtx` | 全部 15 个文档类与说明书的唯一源码 |
| `src/hauthesis.ins` | DocStrip 解包脚本，生成 15 个 `.cls` 与 `dtx-style.sty` |
| `src/hauthesis.pdf` | 说明书成品（`docs/` 中另有一份副本） |
| `src/build.bat` | 在 `src/` 中解包并编译说明书，支持 `unpack`、`clean`、`cleancls` |
| `src/*.cls` | 文档类解包产物，不随仓库提供；可用 `src\build.bat unpack` 或根目录 `make cls` 生成，不应作为源码直接修改 |
| `src/dtx-style.sty` | 说明书样式文件，随仓库提供；由解包脚本生成，不应作为源码直接修改 |
| `templates/` | 15 个可独立编译的模板目录，每个目录包含入口 `.tex`、对应 `.cls` 等；除主论文外均提供 `build.bat` |
| `templates/S-2_thesis/` | 主论文模板，包含 `main.tex`、`contents/`、`reference/`、`code/`、`figures/` 等 |
| `docs/` | 随仓库分发的说明书副本 |
| `.vscode/settings.json` | VS Code 与 LaTeX Workshop 的工具、配方和根文件识别配置 |
| `Makefile` | GNU Make 构建总控 |
| `make.bat` | Windows 批处理构建总控 |
| `latexmkrc` | 根目录 `latexmk` 公共配置 |
| `README.md`、`LICENSE`、`CHANGELOG.md` | 项目说明、许可协议与修改日志 |

## LaTeX 使用方法

本节给出不依赖根目录总控脚本的编译方式；根目录的 `Makefile`、`make.bat` 与各目录的 `build.bat` 见后续章节。

### 1. 直接编译普通模板（XeLaTeX）

以 `S-0_binding-cover` 为例：

```bat
cd templates\S-0_binding-cover
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis-binding-cover.tex
```

其他普通模板同理，进入对应模板目录，把最后一项换成该目录下的入口 `.tex` 即可。

说明：

- 普通模板通常一次 XeLaTeX 即可生成 PDF。
- 如果修改后出现交叉引用、编号等未更新，可重复运行 XeLaTeX，或使用后文『使用 latexmk 编译模板（推荐）』一节的 `latexmk`。
- `-synctex=1` 用于生成 SyncTeX 反向跳转信息；不需要可去掉。
- 每个普通模板目录也提供 `build.bat`，会调用 XeLaTeX 并按模板需要运行一遍或两遍，详见「build.bat 使用方法」。

### 2. 编译主论文 `S-2_thesis`（XeLaTeX + Biber）

主论文使用 `biblatex` + `biber`，完整编译顺序为：

```bat
cd templates\S-2_thesis
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error main.tex
biber main
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error main.tex
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error main.tex
```

输出为 `templates/S-2_thesis/main.pdf`。

### 3. 使用 latexmk 编译模板（推荐）

`latexmk` 会自动处理多次编译、Biber、参考文献和索引，推荐用于所有模板。

在项目根目录执行（以主论文和胶装封面为例）：

```bat
latexmk -cd -r latexmkrc templates/S-2_thesis/main.tex
latexmk -cd -r latexmkrc templates/S-0_binding-cover/hauthesis-binding-cover.tex
```

参数含义：

- `-cd`：切换到源文件所在目录执行编译
- `-r latexmkrc`：显式读取项目根目录下的 `latexmkrc`

根目录 Makefile 的模板构建就是使用同样的调用方式，因此日常更推荐直接运行 `make S-2_thesis` 或 `make S-0_binding-cover`，见后文『Makefile 使用方法』一节。

### 4. 构建 `src/` 中的说明书并解包类文件

`src/hauthesis.dtx` 是全部类文件的源码，`src/hauthesis.ins` 用于 docstrip 解包。

在 `src/` 中手动执行：

```bat
cd src
latex -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.ins
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.dtx
makeindex -s gind.ist -o hauthesis.ind hauthesis.idx
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.dtx
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.dtx
```

生成结果：

- 解包得到的 `hauthesis.cls`、`hauthesis-*.cls`、`dtx-style.sty` 留在 `src/`
- 说明书输出到 `src/hauthesis.pdf`

注意：

- 解包只更新 `src/` 下的类文件，**不会自动覆盖** `templates/` 中各模板目录的 `.cls`
- 如果要让某个模板使用新解包的类文件，需要自行把对应的 `.cls` 同步到该模板目录

以上流程也可以直接由根目录 Makefile 的 `make cls`、`make doc` 完成（`make doc` 已包含 `make cls`）。

`src/` 下另有 `src\build.bat`：无参数运行会依次解包、编译说明书并生成索引；`src\build.bat unpack` 只解包。详见「build.bat 使用方法」。

### 5. 根目录 `latexmkrc` 说明

根目录的 `latexmkrc` 是项目通用 latexmk 配置，主要参数：

```perl
$pdf_mode = 5;
$xelatex = "xelatex -file-line-error -interaction=nonstopmode -synctex=1 %O %S";
$makeindex = "makeindex -s gind.ist -o %D %S";
```

- `$pdf_mode = 5`：使用 XeLaTeX 生成 PDF
- `$xelatex`：设置 XeLaTeX 命令行参数（`%O`、`%S` 为 latexmk 占位符）
- `$clean_ext`：额外加入清理范围的扩展名
- `$makeindex`：说明书索引处理方式

根目录 Makefile 在构建模板时通过 `-r "$(CURDIR)/latexmkrc"` 显式读取它。如果直接进入模板目录运行 `latexmk`，根目录的 `latexmkrc` 不会自动向上继承；此时应在项目根目录用上面的 `latexmk -cd -r latexmkrc ...` 命令，或者使用根目录 Makefile。

### 6. VS Code 与 LaTeX Workshop

若使用 Visual Studio Code 写作，安装 LaTeX Workshop 扩展后即可使用根目录的 [.vscode/settings.json](.vscode/settings.json)。插件会把 `main.tex`、`hauthesis-*.tex` 和 `src/hauthesis.dtx` 识别为根文件；默认配方为 `lastUsed`，保存时不会自动编译，构建需要手动触发。

配置提供六条工具（`latexmk`、`xelatex`、`biber`、`hauthesis-ins`、`hauthesis-dtx`、`makeindex`）和六条配方：

| 配方 | 说明 |
|---|---|
| `latexmk (xelatex)` | 用 latexmk 构建当前模板，通常首选 |
| `xelatex` | 单次 XeLaTeX 编译 |
| `xelatex → biber → xelatex*2` | 主论文的完整编译顺序 |
| `ins → unpack cls+sty` | 只解包 `hauthesis.ins` |
| `ins → xelatex (dtx, 1 pass)` | 解包后单次编译说明书 |
| `ins → xelatex → makeindex → xelatex*2` | 解包后完整编译说明书 |

后三条以 `ins` 开头的配方用于 `src/hauthesis.dtx`，其中 `hauthesis-ins` 工具会在 dtx 所在目录解包。打开对应入口后，从 LaTeX Workshop 的配方列表中选择即可。

## Makefile 使用方法

### 1. 前提

根目录的 `Makefile` 是面向整个项目仓库的通用总控脚本，不针对某一个具体模板。使用前确认：

- 在 `PATH` 中可以使用 `make`（GNU Make）
- 可以使用 `latexmk` 和 XeLaTeX 等 TeX 命令
- 在项目根目录执行 `make`，或使用 `make -C <项目路径> <目标>`

Windows 下 Makefile 会对需要 `cd` 的步骤显式调用 `cmd /c`；`clean` 使用 PowerShell。Linux/macOS 下使用 `sh` 和 `find`。

### 2. 目标一览

| 目标 | 作用 |
|---|---|
| `make help` | 显示所有目标和自动发现的模板列表 |
| `make cls` | 在 `src/` 中解包 `hauthesis.ins` |
| `make doc` | 在 `src/` 中编译 `hauthesis.dtx` → `src/hauthesis.pdf`（自动先执行 `cls`） |
| `make templates` | 自动发现并编译 `templates/` 下的全部模板 |
| `make S-2_thesis` | 只编译指定模板（这里以主论文为例） |
| `make S-0_binding-cover` | 只编译指定模板（这里以胶装封面为例） |
| `make all` | 构建 `doc` 和全部 `templates` |
| `make clean` | 递归清理仓库中的辅助文件 |

`make templates`、`make all` 和单个模板目标都使用 `latexmk -cd -r $(LATEXMKRC)` 构建；因此主论文的 Biber 流程、普通模板的多次编译都由 `latexmk` 自动处理。

### 3. 常用命令示例

```bat
:: 查看目标与当前所有模板名
make help

:: 只解包类文件
make cls

:: 只构建说明书
make doc

:: 构建一个模板
make S-2_thesis
make S-0_binding-cover

:: 一次构建多个指定模板
make S-0_binding-cover S-1-1_topic-review

:: 构建全部模板
make templates

:: 构建说明书 + 全部模板
make all

:: 清理全部辅助文件
make clean
```

### 4. 模板自动发现约定

根 Makefile 通过下面的方式自动获取模板列表：

```makefile
TEMPLATES := $(sort $(patsubst templates/%/,%,$(wildcard templates/*/)))
```

因此：

- `templates/` 下新增一个目录后，不需要修改 Makefile，该目录名会自动成为可用的 make 目标
- 每个模板目录顶层必须有且建议只有一个入口 `.tex` 文件
- 模板构建时会自动在该目录中查找顶层 `.tex`，并使用 `latexmk -cd -r ...` 编译

新增模板的最小要求：

```text
templates/<新模板目录>/
├── <入口>.tex
├── <对应>.cls
├── 其他需要的图片、参考文献等资源
```

之后即可运行：

```bat
make <新模板目录名>
```

### 5. 变量覆盖

根 Makefile 支持覆盖两个命令相关变量：

```bat
make LATEXMK=latexmk S-2_thesis
make LATEXMKRC=C:\path\to\latexmkrc S-2_thesis
```

- `LATEXMK`：指定 latexmk 可执行文件，默认 `latexmk`
- `LATEXMKRC`：指定模板构建时使用的 latexmk 配置，默认 `$(CURDIR)/latexmkrc`

### 6. 清理规则

```bat
make clean
```

会从项目根目录递归清理以下扩展名的辅助文件：

```text
*.aux  *.bcf  *.bbl  *.blg  *.idx  *.ilg  *.ind  *.log  *.out
*.toc  *.xdv  *.hd  *.listing  *.synctex.gz  *.fls
*.fdb_latexmk  *.run.xml
```

说明：

- 清理范围是整个项目目录，包括 `src/` 和所有模板目录
- 不删除 `.pdf` 等最终输出
- 可以使用 `make -n clean` 先预览将被执行的清理命令
- 如果只想清理单个模板，也可以进入该模板目录使用 `latexmk -c`；需要连同生成的 PDF 一起删除时使用 `latexmk -C`

### 7. 注意事项

- `make doc`、`make cls` 只作用于 `src/`，不会自动把解包的类文件同步到各个模板的 `templates/<模板>/` 中
- 模板的类文件以其自身目录中的 `.cls` 为准；如需更新，请手动同步对应 `.cls`
- `make help` 显示的模板列表来自当前 `templates/` 下的实际目录
- 修改根 `latexmkrc` 后，之后通过 Makefile 构建模板会自动使用新配置
- 根 Makefile 不针对单个模板写死路径，主论文 `S-2_thesis` 也只是自动发现的一个模板目标

## make.bat 使用方法

根目录的 `make.bat` 是根 Makefile 的 Windows 批处理版本，功能与 Makefile 对应，只面向 Windows，不依赖 GNU Make。

### 1. 环境要求

- Windows `cmd.exe`
- `PATH` 中有 `latex`、`xelatex`、`biber`、`makeindex`、`latexmk`
- `make.bat clean` 使用 PowerShell
- 脚本使用 CRLF 换行，请保持 Windows 换行格式

### 2. 无参数：双击默认流程

直接双击 `make.bat`，或在项目根目录执行：

```bat
make.bat
```

会依次执行：

1. 在 `src/` 中解包 `hauthesis.ins`
2. 把 `src/` 中生成的类文件复制到对应模板目录：
   - `hauthesis.cls` → `templates/S-2_thesis/`
   - 14 个 `hauthesis-*.cls` → 各自对应的模板目录
   - 共 15 个 `.cls`，会覆盖模板目录中的同名文件
3. 编译 `src/hauthesis.pdf` 说明书（XeLaTeX × 3 + makeindex）
4. 使用 `latexmk -cd -r <根目录>\latexmkrc` 逐个编译 `templates/` 下全部模板
5. 结束后 `pause`，方便双击运行时查看结果

类文件与模板目录的对应关系维护在 `make.bat` 的 `:copy_classes` 段中。

### 3. 带参数：与 Makefile 相同的目标

| 命令 | 作用 |
|---|---|
| `make.bat help` | 显示目标和模板列表 |
| `make.bat cls` | 解包 `src/hauthesis.ins` |
| `make.bat doc` | 解包并编译 `src/hauthesis.pdf` |
| `make.bat templates` | 使用 `latexmk` 编译全部模板 |
| `make.bat S-2_thesis` | 编译指定模板 |
| `make.bat S-0_binding-cover` | 编译指定模板 |
| `make.bat all` | 解包、编译说明书并编译全部模板 |
| `make.bat clean` | 递归清理辅助文件 |

说明：

- 带参数时行为与 Makefile 对应，不会自动把 `src/` 中的类复制到模板目录
- 支持多个参数，按顺序执行，例如：
  ```bat
  make.bat S-0_binding-cover S-1-1_topic-review
  ```
- 模板编译时会自动查找该模板目录顶层的 `.tex` 入口
- `make.bat clean` 会递归清理整个项目的辅助文件，保留 PDF
- 带参数运行时不会在结束处暂停

### 4. 覆盖 `LATEXMK` / `LATEXMKRC`

与 Makefile 一样，`make.bat` 支持不同的 latexmk 命令和配置，但通过环境变量设置：

```bat
set LATEXMK=latexmk
set LATEXMKRC=C:\path\to\latexmkrc
make.bat S-2_thesis
```

- `LATEXMK`：默认 `latexmk`
- `LATEXMKRC`：默认根目录下的 `latexmkrc`

### 5. 与 Makefile 的区别

| 项目 | Makefile | make.bat |
|---|---|---|
| 平台 | Windows / Linux / macOS | 仅 Windows |
| 默认无参数 | 默认构建 `all`（doc + templates） | 解包 + 同步 cls + 说明书 + 全部模板 |
| 复制 cls 到模板 | 不自动复制 | 仅无参数默认流程自动复制 |
| 暂停 | 无 | 无参数成功/失败后暂停 |
| 依赖 | GNU Make | `cmd.exe` + TeX 工具 + PowerShell（clean） |

## build.bat 使用方法

除了根目录的总控脚本，`src/` 与大多数 `templates/<模板目录>/` 下还有各自的 `build.bat`，只作用于自己所在目录。目前共有 15 个：`src/build.bat` 和 14 个模板的 `build.bat`。主论文目录 `templates/S-2_thesis/` 没有 `build.bat`，请使用根目录的 `make.bat S-2_thesis`、`make S-2_thesis` 或 `latexmk`。

### 1. 共同约定

- 脚本内部会切换到自身所在目录，因此在任意位置调用均可
- 在 PowerShell 中需写作 `.\build.bat`，在 `cmd` 中可直接写作 `build.bat`
- 参数不区分大小写，可组合、可换序
- 模板 `build.bat` 直接调用 XeLaTeX，不使用 `latexmk`；其中 `S-1-2_taskbook` 与 `S-1-3_proposal` 编译两遍，其余模板编译一遍
- `src/build.bat` 先解包，再用 XeLaTeX 编译三遍并运行 `makeindex`
- 编译完成后默认暂停；添加 `nopause` 则不暂停
- `clean`、`cleancls`、`help`（`src` 还有 `unpack`）不会触发编译，执行完直接退出，不暂停

### 2. 模板目录的 `build.bat`

进入任意一个模板目录运行（以 `S-1-4_proposal-defense` 为例）：

```bat
cd templates\S-1-4_proposal-defense
build.bat
build.bat nopause
build.bat clean
build.bat cleancls
build.bat clean cleancls
build.bat help
```

| 命令 | 行为 |
|---|---|
| `build.bat` | 编译当前模板的 PDF，保留辅助文件，结束后暂停 |
| `build.bat nopause` | 编译当前模板的 PDF，结束后不暂停 |
| `build.bat clean` | 不编译，仅删除当前目录的辅助文件，保留 PDF 和 `.cls` |
| `build.bat cleancls` | 不编译，仅删除当前目录的 `*.cls`，保留 PDF |
| `build.bat clean cleancls` | 不编译，仅删除辅助文件和 `*.cls`，保留 PDF |
| `build.bat help` | 显示用法，不编译，不暂停 |

`clean` 删除的辅助文件为：

```text
*.aux  *.bcf  *.bbl  *.blg  *.idx  *.ilg  *.ind  *.log  *.out
*.toc  *.xdv  *.hd  *.listing  *.synctex.gz  *.fls
*.fdb_latexmk  *.run.xml
```

说明：

- `clean` 与 `cleancls` 作用于脚本所在的模板目录，不影响其他模板和 `src/`
- `clean`、`cleancls`、`help` 在检查 `xelatex` 之前执行，未安装 TeX 也可以运行
- 模板目录的 `cleancls` 会删除该模板自己的 `.cls`，之后可运行根目录 `make.bat`（无参数默认流程会重新复制全部 `.cls`），或运行 `src\build.bat unpack` 后手动复制对应文件恢复
- 模板的 `.cls` 以其自身目录为准；重新解包 `src/` 不会自动更新模板目录

### 3. `src/` 的 `build.bat`

```bat
cd src
build.bat
build.bat nopause
build.bat unpack
build.bat clean
build.bat cleancls
build.bat clean cleancls
build.bat help
```

| 命令 | 行为 |
|---|---|
| `build.bat` | 依次解包、XeLaTeX 第 1 遍、`makeindex`、XeLaTeX 第 2 遍、第 3 遍，生成 `src/hauthesis.pdf`；保留辅助文件和 `.cls`，结束后暂停 |
| `build.bat nopause` | 同上，结束后不暂停 |
| `build.bat unpack` | 只运行 `hauthesis.ins` 解包，生成 15 个 `.cls` 与 `dtx-style.sty`，不编译、不清理，不暂停 |
| `build.bat clean` | 不编译，仅删除 `src/` 的辅助文件，保留 `hauthesis.pdf`、`.cls` 与 `dtx-style.sty` |
| `build.bat cleancls` | 不编译，仅删除 `src/*.cls`，保留 `hauthesis.pdf` 与 `dtx-style.sty` |
| `build.bat clean cleancls` | 不编译，仅删除辅助文件和 `.cls`，保留 `hauthesis.pdf` 与 `dtx-style.sty` |
| `build.bat help` | 显示用法，不编译，不暂停 |

说明：

- 默认编译流程会先把 `hauthesis.dtx` 解包为类文件，解包结果留在 `src/`，**不会复制到** `templates/` 各模板目录
- `unpack` 只要求 `PATH` 中有 `latex`；编译说明书还需要 `xelatex` 和 `makeindex`
- `clean` 与 `cleancls` 在检查 TeX 工具之前执行，未安装 TeX 也可用于清理
- `clean` 删除的辅助文件列表与模板 `build.bat` 相同

### 4. 与根目录脚本的分工

| 脚本 | 作用范围 | 自动复制 `.cls` 到模板 |
|---|---|---|
| 根 `Makefile` | 整个仓库：`cls`、`doc`、`templates`、`all`、`clean` 及单个模板目标 | 否 |
| 根 `make.bat` | 整个仓库；无参数默认流程会解包、复制 cls、编译说明书并编译全部模板 | 是（仅无参数默认流程） |
| `src/build.bat` | 仅 `src/`：说明书与类文件 | 否 |
| 模板 `build.bat` | 仅该模板目录 | 否 |

常用选择：

- 一键解包、同步类文件、编译说明书和全部模板：直接运行根目录 `make.bat`（无参数）
- 只重编某个模板：使用该模板目录的 `build.bat`，或根目录 `make S-2_thesis`、`make S-0_binding-cover`
- 只处理 `src/`：使用 `src/build.bat`（`unpack`、`clean`、`cleancls`）或根目录 `make cls`、`make doc`
- 只清理某个模板的辅助文件：`templates\<模板目录>\build.bat clean`

## 文档

完整说明书见 [src/hauthesis.pdf](src/hauthesis.pdf)（[docs/hauthesis.pdf](docs/hauthesis.pdf) 为随仓库分发的副本），其源文件就是 [src/hauthesis.dtx](src/hauthesis.dtx)。说明书包括模板介绍、安装、各模板的使用说明以及实现细节；修改类文件或版式前可先查阅对应章节。

### 学位论文文档类选项

以下选项用于主论文的文档类 `hauthesis`：

```latex
\documentclass[windows]{hauthesis}
```

| 选项 | 作用 |
|---|---|
| `windows` / `macos` / `linux` / `none` | 选择中文字体方案（默认 `windows`） |
| `plainfig` | 图连续编号，不带章号 |
| `plaintab` | 表连续编号，不带章号 |
| `plaineqn` | 公式连续编号，不带章号 |
| `plainalg` | 算法连续编号，不带章号 |

四个编号选项互相独立，可任意组合，例如：

```latex
\documentclass[windows, plainfig, plaineqn]{hauthesis}
```

未被模板占用的选项会原样传给 `ctexbook`（如 `zihao=-4`、`scheme=chinese`）。切换编号方式后需要重新编译，交叉引用才会更新。

### 主文件结构

学位论文示例主文件位于 [main.tex](templates/S-2_thesis/main.tex)，按前置、主体、后置组织。下面只示出结构，省略了大部分封面字段，完整可编译示例以该文件为准：

```latex
\documentclass[windows]{hauthesis}

\usepackage[backend=biber, style=gb7714-2015]{biblatex}
\addbibresource{reference/reference.bib}

% 封面信息等字段在此定义，完整字段见 main.tex
\def\YourName{张三}
\def\YourNumber{112300000000}

\begin{document}

\frontmatter
\MakeCover
\include{contents/abstract}
\hautocstart
\tableofcontents
\hautocend

\mainmatter
\input{contents/ch01}
\input{contents/ch02}
\include{contents/conclusion}
\include{contents/acknowledgements}
\include{contents/notes}
\printbibliography
\include{contents/appendix}

\end{document}
```

## 常见问题

<details>
<summary><b>编译时找不到 <code>hauthesis.cls</code> 或其他模板的 <code>.cls</code></b></summary>

模板目录里已经带有对应的 `.cls`，正常使用无需先解包。若误删了类文件，可在项目根目录运行 `make.bat`（无参数时会把全部 15 个 `.cls` 复制到各模板目录），或运行 `src\build.bat unpack` 后手动把对应 `.cls` 复制进模板目录。若只是编译说明书而 `src/` 中缺少类文件，运行 `src\build.bat unpack` 即可。

</details>

<details>
<summary><b>改了 <code>src/hauthesis.dtx</code>，但模板里没有变化</b></summary>

`.dtx` 是源码，不会直接被模板使用。改动后必须解包生成 `.cls` 并复制到各模板目录：在项目根目录运行无参数的 `make.bat` 会自动完成这两步；`make cls`、`make doc` 只更新 `src/`，`src\build.bat unpack` 也只解包到 `src/`。

</details>

<details>
<summary><b>交叉引用显示为 <code>??</code></b></summary>

引用需要多遍编译：前一遍把标签写入辅助文件，后一遍才把它们排进正文。使用根目录 `make.bat`、`Makefile` 或 `latexmk` 会自动处理；手动 XeLaTeX 编译时需至少再编译一到两遍。

</details>

<details>
<summary><b>说明书的目录或索引不完整</b></summary>

说明书的目录、交叉引用和索引需要完整流程：XeLaTeX → `makeindex` → XeLaTeX → XeLaTeX。`src\build.bat`、`make doc`、`make.bat doc` 以及无参数的 `make.bat` 都会执行该流程。手动编译时，`makeindex` 需带 `gind.ist`：

```bat
makeindex -s gind.ist -o hauthesis.ind hauthesis.idx
```

</details>

<details>
<summary><b>提示中文字体找不到</b></summary>

学位论文文档类可通过 `windows`、`macos`、`linux`、`none` 选项指定字体方案；工作材料模板类目前直接调用 SimSun、KaiTi、SimHei，需要确保系统中有这些字体。Windows 通常自带这些字体，其他系统可安装字体或通过字体配置映射；选择 `none` 时需自行配置字体。

</details>

<details>
<summary><b>公式里写中文报错</b></summary>

数学环境不能直接写中文，需要包在 `\text{}` 里：

```latex
\begin{equation}
  \text{目标函数} = \sum_{i=1}^{n} w_i x_i
\end{equation}
```

</details>

<details>
<summary><b>引入代码文件时提示样式或语言未定义</b></summary>
`\codeinputhl` 的可选参数会传给 `listings`，语言名也要写成选项的形式：

```latex
\codeinputhl[language=python]{code/test.py}
```

</details>

<details>
<summary><b>评分表读不到分数</b></summary>

三张评分表从各自模板目录的 `RFs/score-table.xlsx` 或 `.csv` 读取分值，三列分别对应指导教师、评阅教师和答辩组。直接读取 `.xlsx` 需要本机安装 Excel 并在编译时加 `--shell-escape`，根目录脚本默认未开启该参数；也可以在 Excel/WPS 中另存为 UTF-8 编码的 `RFs/score-table.csv`，或使用主文件中的手填分值备用。都读不到时会给出警告而不会中断编译。

</details>

<details>
<summary><b>提交前要清理哪些文件</b></summary>

在单个模板目录运行 `build.bat clean` 只删除当前目录的辅助文件，保留 PDF 和 `.cls`；`build.bat cleancls` 只删除 `.cls`。项目根目录的 `make clean` 或 `make.bat clean` 会递归清理整个项目的辅助文件，保留 PDF。进入某个模板目录后也可以使用 `latexmk -c` 清理辅助文件；需要连同 PDF 一并删除时使用 `latexmk -C`。

</details>

## 参与贡献

欢迎提交 Issue 与 Pull Request。模板套件包含 15 个文档类，涉及版式参数、表格排版、宏包兼容以及各版本 TeX Live 的差异，长期欢迎新的维护者加入。

有意参与者最好具备以下基础：

1. 能读懂 LaTeX 文档类源码，了解 `.dtx` 与 `.cls` 的组织方式；
2. 了解 `ctex` 宏集的页面、字号与标题机制（主论文类由 `ctexbook` 派生，工作材料模板类由 `ctexart` 派生）；
3. 会使用 Git 进行版本管理；
4. 愿意核对版式细节，并记录每处改动的依据。

前两项可以在参与过程中逐步熟悉，并不构成入门门槛。

### 修改源码的注意事项

- 文档类与说明书的源码统一在 `src/hauthesis.dtx`，由 `src/hauthesis.ins` 解包出 15 个 `.cls` 与 `dtx-style.sty`；修改类文件时不要只改 `.cls` 产物
- 改动 `src/hauthesis.dtx` 后，在项目根目录运行无参数的 `make.bat` 可重新解包并同步全部模板类文件；也可以运行 `src\build.bat unpack` 后手动复制对应文件
- 修改后至少编译相关模板并目视检查；提交前用 `build.bat clean` 或根目录的清理命令删除辅助文件
- 根目录 `make.bat` 与各目录的 `build.bat` 使用 Windows CRLF 换行，编辑时请保持换行格式

## 许可

本项目采用 **LaTeX Project Public License 1.3c**（LPPL 1.3c）发布。

这意味着你可以自由使用、修改和分发本模板，但**修改后的版本必须换一个文件名**，以免与原始版本混淆。

许可全文见 [LICENSE](LICENSE)，或访问 <https://www.latex-project.org/lppl/lppl-1-3c/>。

## 作者

主要开发者：

- 刘绪庆（[@lxq2018](https://github.com/lxq2018)）— 邮箱：liuxuqing688@163.com
- 程世轩（[@shxuanc](https://github.com/shxuanc)）— 邮箱：3058778192@qq.com

- 项目仓库：<https://github.com/shxuanc/hauthesis>
- 问题反馈：<https://github.com/shxuanc/hauthesis/issues>

---

## English

**HauThesis** is a LaTeX template suite for the complete undergraduate graduation project and thesis workflow at Huai'an University. It provides 15 independently compilable templates: the thesis template based on the `hauthesis` class and 14 templates for supporting materials, including the binding cover, topic review form, taskbook, proposal, proposal defense record, translation, midterm check, comments, score forms and defense record.

All document classes and the manual are maintained in `src/hauthesis.dtx`; `src/hauthesis.ins` extracts the 15 `.cls` files and `dtx-style.sty`. The manual is available as [src/hauthesis.pdf](src/hauthesis.pdf), with a copy in [docs/hauthesis.pdf](docs/hauthesis.pdf).

**Requirements.** TeX Live 2023 or later (developed and validated with TeX Live 2026), XeLaTeX, biber (thesis only), makeindex (manual), and latexmk (root build scripts). GNU Make is optional. The templates mainly use Times New Roman, SimSun, KaiTi and SimHei; on non-Windows systems these Chinese fonts must be available. The thesis class supports the `windows`, `macos`, `linux` and `none` font options, while the current material classes call SimSun, KaiTi and SimHei directly.

**Building**

- Windows: run `make.bat` in the project root for the full workflow (unpack, copy classes to templates, build the manual, build all templates). Use `make.bat S-2_thesis` or `make.bat S-0_binding-cover` for a single template.
- GNU Make: `make all`, `make S-2_thesis`, `make templates`, `make clean`.
- latexmk: `latexmk -cd -r latexmkrc templates/S-2_thesis/main.tex`.
- Template level: `templates/<template>/build.bat`, with options `nopause`, `clean`, `cleancls` and `help`; `src/build.bat` also supports `unpack`.

Detailed usage and implementation notes are in Chinese in the sections above and in the manual.

**License.** LPPL 1.3c; see [LICENSE](LICENSE). Modified versions must be renamed.
