# iOS 记账 App 入门模板（iPhone 15 Pro）

这个仓库提供了一个适合初学者的 **SwiftUI + SwiftData** 记账应用起步版本。
目标：

1. 能在 iPhone 15 Pro（iOS 17+）运行。
2. 支持新增收支记录。
3. 支持按类型筛选（收入 / 支出）。
4. 自动计算当前筛选下的合计金额。

## 你会学到什么

- SwiftUI 基础界面搭建
- SwiftData 本地数据存储
- `@Query` 读取数据
- `@State` 管理页面状态

## 建议开发环境

- Xcode 15 或以上
- iOS Deployment Target: 17.0
- 设备：iPhone 15 Pro（真机）或对应模拟器

## 快速开始

1. 打开 Xcode，新建 **App** 项目（Interface 选择 SwiftUI，Storage 选择 SwiftData）。
2. 把本仓库中的 Swift 文件拷贝到你的项目对应位置。
3. 运行后点击右上角 `+` 添加账单。
4. 在顶部切换「全部 / 收入 / 支出」查看统计变化。

## 下一步优化建议

- 增加分类（餐饮、交通、娱乐等）
- 按月统计和图表（Charts）
- 导出 CSV
- iCloud 同步
- Face ID 解锁

如果你愿意，我可以在下一步继续帮你做：

- 第 2 版：按月报表 + 分类饼图
- 第 3 版：预算提醒（超过预算推送通知）
