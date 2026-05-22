# 本地控制台

双击 `start.bat` 启动，浏览器会打开：

```text
http://127.0.0.1:8787
```

设置页：

```text
http://127.0.0.1:8787/setting.html
```

手机或同一局域网设备访问时，使用本机局域网 IP：

```text
http://<本机局域网IP>:8787
```

停止服务：运行 `stop.bat`。

## 目录自包含

运行只需要当前目录里的文件，不需要额外安装 Node.js 或全局 npm 包。

- `runtime/node/node.exe`：内置便携版 Node.js。
- `server.js`：本地后端服务，只使用 Node.js 内置模块。
- `index.html`：主页面。
- `setting.html`：设置页。
- `config.json`：接口地址、模型名、API Key。
- `data/settings.json`：页面设置、上下文长度、图片默认参数。
- `data/sessions/*.json`：会话记录。
- `data/images/*`：生成图片。
- `data/uploads/*`：上传图片。
- `data/model-cache.json`：模型列表缓存。
- `data/image-debug.log`：图片接口调试日志。

把整个文件夹复制到另一台 Windows 电脑后，双击 `start.bat` 即可运行。

## 配置

默认配置在 `config.json`：

```json
{
  "apiBase": "http://149.13.91.52:8080",
  "chatModel": "gpt-5.5",
  "imageModel": "gpt-image-2",
  "apiKey": "..."
}
```

`data/settings.json` 保存界面设置和默认参数。`config.json` 的固定配置优先级更高。

## 注意

- 浏览器不直接访问远程 API，所有请求都通过本地 `server.js` 代理。
- 远程模型接口仍需要网络可达，这是外部服务依赖，不是本机安装依赖。
- Windows 防火墙如果拦截 Node.js，局域网手机访问可能需要允许 `runtime/node/node.exe` 通过防火墙。
