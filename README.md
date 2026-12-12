# k-distributed-lease

K 语言的租约管理库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单协调者租约状态机，按持有者、代号和消息序号续约，拒绝过期、乱序与重放。需要外部单调时钟，不实现共识或网络。

## 使用

```k
import distributed_lease from "kense-labs/k-distributed-lease@main";
```

[实际接口](distributed_lease.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为三个节点、持有者、过期与重放组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
