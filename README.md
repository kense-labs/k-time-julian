# k-time-julian

K0058 · 儒略日换算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

公历与天文儒略日(JDN)/简化儒略日(MJD)双向换算器，严格校验平闰年及每月天数，拒绝超界日期。

## 架构与安装

根门面 [`time_julian.k`](time_julian.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_julian;`：

```sh
k add kense-labs/k-time-julian --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_julian.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：测试 1900/2000/2024 闰日边界、1970-01-01(JDN 2440588) 与多组非法日期，验证往返还原精确一致。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
