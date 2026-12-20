# 有限域契约验证

- 实现提交 `7f3dfae620fb748ce3425261999e7eb35f595562`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为惰性查询计划校验与构建器，要求计划以 SCAN(1) 起步且阶段合法有序，估算计划基数与算子深度。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 8 个，为假的有 22 个。
- 输入边界为首算子 1..3、后续算子组合与步数 0..3 共 36 组惰性逻辑计划。
- 契约文件 SHA-256 为 `e1e43dabdbf20931e19d4f54b6e94da7d3120e80b5d2afc0f4cdd42741c405aa`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ops[0] != 1 {` 改为 `    if ops[0] == 1 {` 后，第 1 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
