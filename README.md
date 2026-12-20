# k-workflow-permissions

K0958 · 令牌权限模型 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CI 令牌最小权限裁决器，严格禁止工作流申请权限（none=0/read=1/write=2）超越仓库上限策略，且外部 fork 强制钳制为只读或无权限。

## 架构与安装

根门面 [`workflow_permissions.k`](workflow_permissions.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import workflow_permissions;`：

```sh
k add kense-labs/k-workflow-permissions --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](workflow_permissions.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：申请权限 × 仓库上限 × fork 标志共 36 组最小权限裁决。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
