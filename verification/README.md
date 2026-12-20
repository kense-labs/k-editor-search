# 有限域契约验证

- 实现提交 `24d42e958e7a7a1c98036269d398397e0bc39ae8`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为文档无重叠全量查找替换引擎，统计精确替换次数、生成替换后文本并拒绝空检索模式或输出溢出。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 16 个，为假的有 11 个。
- 输入边界为源文本、查找模式与替换文本组合共 36 组查找替换验证。
- 契约文件 SHA-256 为 `b9f929b3b3d3d4a2f0b2638e8cf4e00816611dc5fa9f8e648c43a73de47852d1`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if editor_search_core::matches_at(src, i, needle) {` 改为 `    if false {` 后，第 3 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
