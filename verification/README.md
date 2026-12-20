# 有限域契约验证

- 实现提交 `5bed780e50ee0a59fb1b7f7303372c0610629ecd`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为同义词等价组查询扩展器，查找词项所属同义组并在 max_terms 上限内去重扩展，支持无同义词原样保留。
- [独立判据及枚举](model.k) 生成 28 个观察值，期望为真的有 18 个，为假的有 10 个。
- 输入边界为词项编号 0..5 与扩展上限 0..4 共 24 组同义词扩展。
- 契约文件 SHA-256 为 `203622ac9fca4f0f162bc572541ee3477337a2f395b207f76e11d118df108995`。

## 结果

```text
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
states: 57 generated, 29 distinct, 0 left on queue, depth 2
actions (times enabled): Done=28 Evaluate=28
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if grp == target_grp && i != term_id && expanded < max_terms {` 改为 `        if grp == target_grp && expanded < max_terms {` 后，第 19 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
