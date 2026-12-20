# k-ml-scaler

K1683 · 数值标准化 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

仅在训练前缀拟合均值与标准差的 Z-score 数值标准化器，确保验证集不参与统计估计。

## 架构与安装

根门面 [`ml_scaler.k`](ml_scaler.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ml_scaler;`：

```sh
k add kense-labs/k-ml-scaler --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ml_scaler.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：训练样本数、常数训练集与验证值组合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
