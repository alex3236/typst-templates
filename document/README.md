# 带封面的文档模板

一个带有封面、目录、正文结构、封底的 Typst 写作模板。

你可以通过 `main.typ` 及其产物了解模板的功能和用法。

```typst
#import "lib.typ": *

#show: project.with(
  title: "带封面的文档模板",
  author: ("作者", "另一个作者", "Yet Another Author"),
  subtitle: "这是一个可爱的副标题",
  date: datetime.today(),
)

// Content here

#back-cover[]
```