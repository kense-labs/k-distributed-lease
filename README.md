# k-distributed-lease

K0781 · 租约管理 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单协调者租约状态机，按持有者、代号和消息序号续约，拒绝过期、乱序与重放。需要外部单调时钟，不实现共识或网络。

## 架构与安装

公开接口与实现位于 [`distributed_lease.k`](distributed_lease.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_lease;`：

```sh
k add kense-labs/k-distributed-lease --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_lease.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：三个节点、持有者、过期与重放组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
