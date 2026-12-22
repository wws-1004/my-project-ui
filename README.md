# WWS UI

这个私有仓库同时提供 Flutter 包 `wws_ui` 和 Vue 包 `@wws-1004/ui`，以 Flutter 应用的浅色主题为基准。两端共用 `tokens.json` 中的颜色、字体、字号、圆角、内边距、阴影、动效和项目主题。Flutter 使用 Material 控件，Vue 使用原生表单元素和 Vue 3 组件。路由、网络、头像资源和业务状态留在应用中。

| Flutter | Vue 3 / CSS |
| --- | --- |
| AppTheme.light / AppTypography | .wws-headline-large 等六种字阶、--wws-* |
| SurfaceCard | WwsCard，as 支持 form、aside、article、section、div |
| CompactSearchField | WwsSearch，v-model 绑定字符串，支持清空 |
| AppButton | WwsButton，支持 busy、disabled、type 和 icon 插槽 |
| TagChip | WwsTag |
| ErrorNotice | WwsErrorNotice，提供 message 和可选的 @retry |
| SectionTitle | WwsSectionTitle，提供 eyebrow、title 和 trailing 插槽 |
| Reveal / Pressable | .wws-reveal / .wws-pressable |
| ProjectPalette | .wws-project 配合 data-theme，未知值使用默认浅色 |
| InputDecorationTheme | input、textarea 使用 .wws-field |

## 安装前准备

开发机和构建环境需要有这个私有仓库的 Git 读取权限。使用系统 Git 凭据管理器或 CI 的只读凭据，避免把令牌写进依赖地址或锁文件。以下示例将两端固定到 `v0.1.1`。

## Flutter

在应用的 `pubspec.yaml` 增加以下依赖，然后执行 `flutter pub get`。仓库根目录就是 Flutter 包，要求 Dart 3.10.7 及以上的 3.x 版本、Flutter 3.38 及以上版本。

```yaml
dependencies:
  wws_ui:
    git:
      url: https://github.com/wws-1004/my-project-ui.git
      ref: v0.1.1
```

```dart
import 'package:flutter/material.dart';
import 'package:wws_ui/wws_ui.dart';

void main() {
  runApp(MaterialApp(
    theme: AppTheme.light,
    home: const Scaffold(body: SurfaceCard(child: TagChip('Flutter'))),
  ));
}
```

## Vue 3.5 + Vite

在应用目录运行以下命令。若在 npm workspaces 根目录执行，可追加 `--workspace=<子应用名>` 指定使用该库的应用。

```sh
npm install 'git+https://github.com/wws-1004/my-project-ui.git#v0.1.1'
```

包导出 Vue 单文件组件，使用组件时在 Vite 中启用 `@vitejs/plugin-vue`。样式入口只需在应用中导入一次。只使用 CSS、JSON 或 Tailwind 配置时无需安装 Vue。

```vue
<script setup lang="ts">
import { ref } from 'vue'
import { WwsButton, WwsCard, WwsSearch, WwsTag } from '@wws-1004/ui'
import '@wws-1004/ui/styles.css'

const query = ref('')
</script>

<template>
  <WwsCard>
    <WwsSearch v-model="query" placeholder="搜索项目" />
    <WwsTag>{{ query }}</WwsTag>
    <WwsButton @click="query = ''">重置</WwsButton>
  </WwsCard>
</template>
```

Tailwind 3 使用 `import { colors, fontFamily } from '@wws-1004/ui/tailwind'`，分别传给 `theme.extend.colors` 和 `theme.extend.fontFamily.sans`。只需变量和字阶时用 `@wws-1004/ui/tokens.css`。

## 更新与打包

修改 `tokens.json` 后，在本目录执行以下命令。生成的 Dart 与 CSS 一起提交，安装应用不需要运行生成器。组件代码分别在 `lib/src` 与 `web`。每次分发都要同步递增 package.json 和 pubspec.yaml 版本，再更新应用锁文件。

```sh
npm run generate
npm run check
flutter pub get
flutter test
npm pack
```

`npm pack` 生成 `wws-1004-ui-0.1.1.tgz`。无仓库访问权限的部署环境也可通过 `npm install ./vendor/wws-1004-ui-0.1.1.tgz` 使用提前准备好的安装包。

发布新版本时，将两份版本号和生成文件一起提交，给对应提交添加同版本的 Git 标签，例如 `v0.1.2`，并推送代码和标签。各应用更新依赖中的标签并提交锁文件后即可使用新版本。

## 可选的 GitHub Packages 分发

在本仓库的 Actions 中手动运行 **Publish WWS UI**，选择要发布的标签。工作流使用仓库的 `GITHUB_TOKEN` 发布到 GitHub Packages，普通推送不触发发布。已发布过的版本号不能重复使用。

若已发布 `0.1.1`，并且 npm 已配置 `@wws-1004` 对应的仓库和读取权限，应用也可以按版本号安装。

```sh
npm config set @wws-1004:registry https://npm.pkg.github.com --location=project
npm login --scope=@wws-1004 --auth-type=legacy --registry=https://npm.pkg.github.com
npm install @wws-1004/ui@0.1.1 --save-exact
```

登录时使用具备 `read:packages` 权限的个人访问令牌（classic）。使用 Git 标签安装的项目无需配置 GitHub Packages。
