#let distr(w: auto, s) = {
  box(width: w, stack(dir: ltr, ..s.clusters().map(x => [#x]).intersperse(1fr)))
}

#let fdate(date) = date.display("[year]年[month]月[day]日")

#let three-line-table = it => {
  if it.children.any(c => c.func() == table.hline) {
    return it
  }

  let meta = it.fields()
  meta.stroke = none
  meta.remove("children")

  let header = it.children.find(c => c.func() == table.header)
  let cells = it.children.filter(c => c.func() == table.cell)

  if header == none {
    let columns = meta.columns.len()
    header = table.header(..cells.slice(0, columns))
    cells = cells.slice(columns)
  }

  return table(
    ..meta,
    table.hline(stroke: .5pt),
    header,
    table.hline(stroke: 1pt),
    ..cells,
    table.hline(stroke: .5pt),
  )
}

#let __cover = content => {
  page(
    numbering: none,
    background: none,
    [
      #place(
        dy: -1cm,
        image("sxct.png", width: 6.5cm),
      )
      #set text(size: 18pt)
      #v(20%)
      #align(center, [
        #set text(size: 48pt, font: "SimSun")
        *实验报告*
      ])
      #v(3em)
      #show grid.cell: it => {
        let stroke = none
        if (it.x == 1) {
          stroke = (bottom: 0.5pt)
        }
        block(it, stroke: stroke, width: 100%, inset: 4pt)
      }
      #align(center, grid(
        columns: (5em, 12em),
        gutter: (0.5em, 0.6em),
        ..content
          .enumerate()
          .map(((i, v)) => if (calc.even(i)) {
            distr(v, w: 4em) + "："
          } else {
            v
          })
      ))
      #align(bottom + center, context [
        #set text(font: "SimSun", size: 22pt)
        #h(1em) #fdate(document.date)
        #v(1em)
      ])
    ],
  )
}

#let __info-table = (student-id, location, content-padding) => {
  set text(
    size: 14pt,
  )

  set table(
    stroke: .5pt,
    inset: 6pt,
    align: center,
  )

  show table.cell: it => {
    v(.2em)
    it
    v(.2em)
  }

  let table-content = context table(
    columns: (5em, 1fr, 4em, auto, 5em, 1fr),
    rows: 2em,

    // 第一行：学生姓名 | 学号 | 实验成绩
    // 三个栏位等宽
    [学生姓名], document.author.first(),
    [学号], student-id,
    [实验成绩], [],

    // 第二行：实验项目名称（占满整行6列）
    table.cell(colspan: 2)[实验项目名称], table.cell(colspan: 4, document.title),

    // 第三行：实验地点（3列） | 实验日期（3列）
    [实验地点], table.cell(colspan: 2, location),
    [实验日期], table.cell(colspan: 2)[#fdate(document.date)],
  )

  place(
    dx: -content-padding,
    dy: -content-padding,
    box(
      width: 100% + content-padding * 2,
      table-content,
    ),
  )

  context v(measure(table-content).height + 0.5em)
}

#let project(
  title: "实验名称",
  school: "学院名称",
  major: "专业名称",
  course: "课程名称",
  class: "班级",
  author: "学生",
  student-id: "学号",
  teacher: "指导老师",
  location: "实验地点",
  date: datetime.today(),
  content-padding: 0.3cm,
  body,
) = {
  set document(title: title, author: author, date: date)

  set page(
    margin: (top: 2.5cm + content-padding, bottom: 2.5cm, left: 3cm + content-padding, right: 3cm + content-padding),
    numbering: "1",
    background: context [
      #let width = page.width - page.margin.left - page.margin.right
      #let height = page.height - page.margin.top - page.margin.bottom

      #place(
        dx: page.margin.left - content-padding,
        dy: page.margin.top - content-padding,
        rect(stroke: .5pt, width: width + content-padding * 2, height: height + content-padding * 2),
      )
    ],
  )

  set text(font: "FangSong", size: 12pt)
  set heading(numbering: "1.")
  show heading: it => {
    set text(size: 13pt)
    box(width: 100%)[
      #if it.numbering != none {
        counter(heading).display()
        if it.level == 1 {
          "、"
        }
      }
      #it.body
    ]
  }
  show heading.where(level: 1): it => {
    set text(size: 14pt)
    set heading(numbering: "一")
    it
  }

  __cover((
    "学院名称",
    school,
    "专业名称",
    major,
    "课程名称",
    course,
    "班级",
    class,
    "学生姓名",
    author,
    "指导老师",
    teacher,
  ))

  __info-table(student-id, location, content-padding)

  show table: three-line-table
  counter(page).update(1)

  body
}
