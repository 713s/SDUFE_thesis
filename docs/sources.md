# 资源、来源与公开发布边界

## 校名题字

`../figures/sdufe-wordmark.jpg` 从用户提供的山东财经大学博士论文封面裁切：807 × 167 像素、灰度 JPEG、220 dpi。学校官网另行公布了标准校名图案，并要求校名、校标等采用学校公布的图案，不得擅自更改字体：<https://www.sdufe.edu.cn/info/1068/6306.htm>。

SHA-256：`2855dc19463581a65a10b6f9b2d875aaf0c685036d5829b5d698f876f31e3d15`

该图只用于还原论文封面题字，不适用项目的 MIT 许可证。学校名称、标准字及相关标识的权利归其权利人所有；本项目不代表山东财经大学官方发布或认可。

## 私有审计材料

开发期间使用过一篇用户提供论文的前置页渲染图，用于比对封面、题名页、声明和摘要。此类页面不参与编译，也不随公开仓库分发。

## 参考文献样式

`../sdufe-gbt7714-2015.bst` 来自 `zepinglee/gbt7714-bibtex-style` 的 `v2.1.9` 标签下 `gbt7714-numerical.bst`。上游源文件的 Git blob SHA 为 `6b8c5f21a01ce0e3eaaaf6c5246d7122f3791e6a`。本地只增加来源说明，并将 `end.with.period` 默认值从 `1` 改为 `0`，以满足学校规范“每条参考文献末尾不加结束符”的要求。

当前本地文件 SHA-256：`8d9dc51ba98f339cef5995a8e29e34e7254ed2696ecc762d873d8ef034785c87`

上游：<https://github.com/zepinglee/gbt7714-bibtex-style>

## 预览图

`images/cover-preview.png` 从模板示例 PDF 的第一页生成。除其中包含的学校校名题字适用上述权利边界外，预览图随模板文档一同发布。
