# k-search-synonym

K0711 · 同义词扩展 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

同义词等价组查询扩展器，查找词项所属同义组并在 max_terms 上限内去重扩展，支持无同义词原样保留。

## 架构与安装

根门面 [`search_synonym.k`](search_synonym.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_synonym;`：

```sh
k add kense-labs/k-search-synonym --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_synonym.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：词项编号 0..5 与扩展上限 0..4 共 24 组同义词扩展。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
