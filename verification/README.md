# 有限域契约验证

- 实现提交 `d038cf671f531873cee4cb478d96eae14501cf51`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为幻灯片母版布局套用器，按母版模板类型（标题页/双栏内容/纯图页）生成占位符槽位并继承背景色与页码开关。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 12 个，为假的有 12 个。
- 输入边界为母版编号、覆写背景色与页码显示开关共 48 组母版套用验证。
- 契约文件 SHA-256 为 `a43dc9300a0db67f214c51c90b6b29a1d6b018bda043836a94bdee0a77251f0b`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let bg = if override_bg > 0 { override_bg } else { master_bg };` 改为 `    let bg = master_bg;` 后，第 10 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
