# 发布清单

## 1. 发布前

1. 更新 `sdufethesis.cls` 中的版本和日期。
2. 将 `CHANGELOG.md` 的 `Unreleased` 内容归入新版本。
3. 使用安装了规定字体的环境运行：

```bash
./verify-template.sh
```

4. 人工查看中文封面、英文封面、题名页、目录、正文、参考文献和成果页。
5. 确认 `git status --short` 只包含预期修改，且没有个人论文、字体或构建中间文件。

## 2. 提交和标签

```bash
git add --all
git commit -m "chore: prepare vX.Y.Z"
git tag -a vX.Y.Z -m "vX.Y.Z"
git push origin main
git push origin vX.Y.Z
```

## 3. GitHub Release

GitHub 自动提供源码归档。若要附加示例 PDF，应上传本地严格核验生成的 `main.pdf`，并在说明中注明使用的 TeX Live 版本和字体；不要把 CI 兼容字体 artifact 当作正式版式样例。

发布说明至少包含：主要变化、兼容性说明、已知边界、许可证和学校非官方声明。
