# k-office-slide

K1396 · 幻灯片母版 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

幻灯片母版布局套用器，按母版模板类型（标题页/双栏内容/纯图页）生成占位符槽位并继承背景色与页码开关。

## 架构与安装

根门面 [`office_slide.k`](office_slide.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_slide;`：

```sh
k add kense-labs/k-office-slide --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_slide.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：母版编号、覆写背景色与页码显示开关共 48 组母版套用验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
