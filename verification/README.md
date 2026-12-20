# 有限域契约验证

- 实现提交 `1f51a7805cde10d41ed7bddd7674f581c570e342`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Stata (.dta) 统计表格文件头解析，校验 <stata_dta> 根标签、发行版本 (117/118/119)、字节序与变量/观测数。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 2 个，为假的有 14 个。
- 输入边界为根标签、Stata 版本与变量观测数共 16 组 DTA 表格验证。
- 契约文件 SHA-256 为 `c9fd4b193f3ad3e0f704c6d7f31ae182f09facd388c5ceb23ceb185f92568913`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if release < 117 || release > 119 {` 改为 `    if release < 100 || release > 119 {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
