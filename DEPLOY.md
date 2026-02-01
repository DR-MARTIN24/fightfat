# 夫妻健身轻应用 — 部署说明

## 一、食谱文字颜色

制作计划页中「做法」步骤文字已改为橘色（`text-brand-500`），与「燕麦加水或牛奶煮软。」等说明文字一致，便于阅读。

---

## 二、部署到 GitHub Pages（推荐）

### 1. 在 GitHub 上新建仓库

1. 登录 [GitHub](https://github.com)，点击右上角 **+** → **New repository**。
2. 仓库名建议：`couple-fitness` 或 `fitness-app`。
3. 选择 **Public**，不勾选「Add a README」，点击 **Create repository**。

### 2. 在本地推送代码

在**本机**打开 PowerShell 或命令提示符，执行（把 `你的用户名` 换成你的 GitHub 用户名）：

```powershell
cd "C:\Users\admin\Desktop\健身专家\健身轻应用"
git init
git add index.html README.md DEPLOY.md
git commit -m "夫妻健身轻应用 v0.1"
git branch -M main
git remote add origin https://github.com/你的用户名/couple-fitness.git
git push -u origin main
```

若仓库名不是 `couple-fitness`，请把上面地址里的 `couple-fitness` 改成你的仓库名。

### 3. 开启 GitHub Pages

1. 打开该仓库页面，点击 **Settings** → 左侧 **Pages**。
2. **Source** 选 **Deploy from a branch**。
3. **Branch** 选 **main**，文件夹选 **/ (root)**，点 **Save**。
4. 等待 1～2 分钟，页面会显示：`Your site is live at https://你的用户名.github.io/couple-fitness/`。

### 4. 访问地址

- 地址格式：**https://你的用户名.github.io/仓库名/**
- 例如：`https://zhangsan.github.io/couple-fitness/`
- 用手机或电脑浏览器打开该链接即可使用（需登录后使用）。

---

## 三、部署到 Supabase（静态托管）

Supabase 主要提供数据库与认证，静态网页可放在 **Supabase Storage** 的公开桶里，或与 GitHub Pages 配合（前端用 GitHub Pages，后端用 Supabase）。

### 方式 A：Supabase Storage 放单页

1. 登录 [Supabase](https://supabase.com) → 进入你的项目。
2. 左侧 **Storage** → 新建一个 **Public** 桶，例如命名为 `web`。
3. 在桶里上传 **index.html**（可重命名为 `index.html` 放在根目录）。
4. 在 Storage 中为该文件生成**公开 URL**（如 `https://xxx.supabase.co/storage/v1/object/public/web/index.html`）。
5. 用浏览器访问该 URL 即可打开应用。

注意：单页应用只有一个 HTML，所有逻辑都在内；若以后做多页面或接 Supabase Auth，再考虑用 Vercel/Netlify 部署前端并连接 Supabase。

### 方式 B：前端 GitHub Pages + 后端 Supabase

- 前端：按上面「二」部署到 GitHub Pages。
- 后端：在 Supabase 创建项目，后续在应用里接 Supabase Auth 和数据库，把前端的 API 地址改为你的 Supabase 项目 URL 和 Key。

---

## 四、部署后建议

1. **仅家人使用**：不要对外公开分享链接；如需更私密，可考虑加一层简单密码（后续在登录页实现）。
2. **HTTPS**：GitHub Pages 与 Supabase 默认 HTTPS，可直接在手机浏览器中使用。
3. **PWA**：当前为单页 HTML，若需「添加到主屏幕」，可后续加 `manifest.json` 和 Service Worker。

完成上述任一种部署后，用手机或电脑打开对应链接即可使用夫妻健身轻应用。
