# 文档查找替换接口草案

建议导入名为 `editor_search`。以下为讨论用伪签名，未承诺 K ABI。

```text
replace_all(input, options) -> Result
search_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 文档版本与编辑指令，首个夹具使用「为文档查找替换构造最小有效文档版本与编辑指令，调用 replace_all。对照组覆盖多行 Unicode 文本插入后撤销」 |
| 成功 | 返回增量编辑结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。失效版本的编辑须拒绝或重定位 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
