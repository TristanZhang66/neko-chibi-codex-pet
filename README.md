# Neko Chibi Codex Pet

一个黑猫帽、透明眼镜、半眯眼、长外套的小小日系 Q 版 Codex Pet。

它的精神状态很稳定：看起来困，实际上在观察你的终端；看起来不想上班，实际上已经替你进入低功耗陪伴模式。

![Neko Chibi contact sheet](./preview/contact-sheet.png)

## 这是什么

`Neko Chibi` 是一个自定义 Codex Pet 包，包含：

```text
neko-chibi/
├── pet.json
└── spritesheet.webp
```

图集规格：

```text
1536 x 1872
8 columns x 9 rows
192 x 208 per cell
transparent background
```

支持的状态：

```text
idle
running-right
running-left
waving
jumping
failed
waiting
running
review
```

## 安装

克隆仓库：

```bash
git clone https://github.com/TristanZhang66/neko-chibi-codex-pet.git
cd neko-chibi-codex-pet
```

复制到 Codex 的本地宠物目录：

```bash
mkdir -p ~/.codex/pets
cp -R neko-chibi ~/.codex/pets/
```

或者直接运行：

```bash
./install.sh
```

然后打开 Codex：

1. 进入 `Settings > Appearance > Pets`
2. 点击 `Refresh local pets`
3. 选择 `Neko Chibi`
4. 获得一只半眯眼黑猫帽小助手

## 预览

这版动画由用户提供的视频直接抽帧制作，每个 Codex 状态都有 8 帧：

![Neko Chibi video timeline](./preview/video-timeline.png)

| State | Preview |
| --- | --- |
| idle | ![idle](./preview/idle.gif) |
| running-right | ![running-right](./preview/running-right.gif) |
| running-left | ![running-left](./preview/running-left.gif) |
| waving | ![waving](./preview/waving.gif) |
| jumping | ![jumping](./preview/jumping.gif) |
| waiting | ![waiting](./preview/waiting.gif) |
| running | ![running](./preview/running.gif) |
| review | ![review](./preview/review.gif) |
| failed | ![failed](./preview/failed.gif) |

## 设计说明

这个宠物基于用户提供的三视图参考制作，保留了几个核心识别点：

- 黑色猫猫帽，帽子上有黄色猫眼和白色胡须
- 透明圆框眼镜
- 浅金色刘海和半眯眼
- 灰黑色长外套、黑衬衫、斜纹领带
- 日系 Q 版 3D toy 风格，软萌但有一点臭脸

为了让动画更自然，这版没有再用静态图硬做局部变化，而是从视频里按顺序切出 9 段动作，每段抽 8 帧，再统一抠背景、裁切、缩放并拼成 Codex Pet 图集。这样每一帧都来自视频里的完整角色画面，可以保留原视频里的表情、姿势和动作节奏。

当前行为调整：

- `running-left` 行由 `running-right` 行逐帧镜像生成。
- `failed` 行使用举手头顶红叉的失败动画。
- `waiting` 和 `running` 行都使用敲电脑动画；这里的 `running` 指 Codex 正在运行任务，不是左右跑步。
- `idle` 行混入了 `idle`、`waving`、`review` 的画面，形成一个固定的混合待机循环。
- 真正“每 5 秒随机播放 idle/waving/review 之一”需要 Codex/OpenPets 播放器支持；仅靠 `spritesheet.webp` 只能提供固定行和固定帧序列。

## 文件说明

`neko-chibi/pet.json`:

```json
{
  "id": "neko-chibi",
  "displayName": "Neko Chibi",
  "description": "A sleepy Japanese chibi 3D toy character wearing a black cat hood, round glasses, and a charcoal coat.",
  "spritesheetPath": "spritesheet.webp"
}
```

`neko-chibi/spritesheet.webp` 是实际动画图集。

`preview/` 里是预览图和每个状态的 GIF。

## 授权

本仓库中的生成宠物资产以 [CC BY 4.0](./LICENSE) 授权发布。

你可以使用、修改、再分发，但请保留署名。用户提供的原始参考图不包含在本仓库授权范围内。
