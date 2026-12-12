# k-http-pool

K 语言的长连接复用库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按来源隔离长连接，单连接独占租约，未读完、关闭或协议错误后不得复用。套接字由调用方关闭。

## 使用

```k
import http_pool from "kense-labs/k-http-pool@main";
```

[实际接口](http_pool.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为来源匹配、完整消费、关闭和重复释放组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
