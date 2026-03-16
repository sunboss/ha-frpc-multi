# FRP 多端口转发 - Home Assistant 加载项

支持多个端口转发的 FRP 客户端加载项。

## 安装

1. HA → 设置 → 加载项 → 加载项商店
2. 右上角 ⋮ → 仓库
3. 添加仓库地址：`https://github.com/sunboss/ha-frpc-multi`
4. 刷新后找到 "FRP 多端口转发" → 安装

## 配置

在加载项配置页面设置 FRP 服务器信息和转发规则。

### 示例
```yaml
server_addr: frp.1234r.com
server_port: 7000
auth_token: your_token
proxies:
  - name: ha
    type: tcp
    local_ip: 192.168.1.66
    local_port: 8123
    remote_port: 7002
  - name: openclaw
    type: tcp
    local_ip: 192.168.1.66
    local_port: 18790
    remote_port: 7003
```

## 支持架构
- aarch64 (树莓派4/5)
- amd64
- armv7
