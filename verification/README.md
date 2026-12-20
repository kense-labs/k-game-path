# 有限域契约验证

- 实现提交 `eec20798d5c60f6e10fe575cd12b5fccb9e86bcb`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 移动路径共线抽稀平滑器，剔除冗余共线中间路点并始终保留起终点，确保简化后顶点数单调不增。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 6 个，为假的有 4 个。
- 输入边界为路点数(0..5)与共线/折线构型共 16 组路径平滑验证。
- 契约文件 SHA-256 为 `b90d4c46081f5b1b1eea4861ff2abab60b02615a38971a04a83c13c52793a88c`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if !game_path_core::is_collinear(xs[i - 1], ys[i - 1], xs[i], ys[i], xs[i + 1], ys[i + 1]) {` 改为 `        if true {` 后，第 6 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
