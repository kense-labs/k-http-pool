# 有限域契约验证

- 实现提交 `5f3b5a41d355e2c121bc9e1c39a0645a8e7b3ceb`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按来源隔离长连接，单连接独占租约，未读完、关闭或协议错误后不得复用。套接字由调用方关闭。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 1 个，为假的有 7 个。
- 输入边界为来源匹配、完整消费、关闭和重复释放组合。
- 契约文件 SHA-256 为 `f5fc4c41ce05140c8ad1538d130a51046bef31706a337cca29d5e6f8435b410c`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !consumed || closing { c.valid = false; } return true;` 改为 `    if !consumed && closing { c.valid = false; } return true;` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
