#!/usr/bin/env python3
"""一键同步 + 打包。

用法：
    python build.py                 同步 portable/skills 并重打全部 zip
    python build.py --sync-plugin   另外同步到 WorkBuddy 插件目录（会覆盖已注册插件）

唯一的源是 plugin/software-launchpad/skills/。portable/ 下的 skills、single/*.zip、
software-launchpad-skills.zip 都是它的派生产物，不要直接改。
"""
import shutil
import sys
import zipfile
from pathlib import Path

# Windows 控制台默认编码会让中文输出变成乱码，统一切到 UTF-8
if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")

ROOT = Path(__file__).resolve().parent
SRC = ROOT / "plugin" / "software-launchpad" / "skills"
PORTABLE = ROOT / "portable"
SKILLS = PORTABLE / "skills"
SINGLE = PORTABLE / "single"
PLUGIN_DST = (
    Path.home()
    / ".workbuddy"
    / "plugins"
    / "marketplaces"
    / "workbuddy-plugins-local"
    / "software-launchpad"
)


def sync_skills():
    if SKILLS.exists():
        shutil.rmtree(SKILLS)
    shutil.copytree(SRC, SKILLS)
    print(f"[1/3] skills 已同步 -> {SKILLS}")


def zip_dir(src_dir: Path, out_zip: Path, prefix: str):
    """prefix 为 zip 内的路径前缀，单技能包用技能名，总包用 skills。"""
    out_zip.parent.mkdir(parents=True, exist_ok=True)
    if out_zip.exists():
        out_zip.unlink()
    with zipfile.ZipFile(out_zip, "w", zipfile.ZIP_DEFLATED) as zf:
        for path in sorted(src_dir.rglob("*")):
            if path.is_file():
                rel = path.relative_to(src_dir).as_posix()
                zf.write(path, f"{prefix}/{rel}" if prefix else rel)
    print(f"      {out_zip.relative_to(ROOT)}")


def build_zips():
    names = sorted(p.name for p in SRC.iterdir() if p.is_dir())
    for name in names:
        zip_dir(SKILLS / name, SINGLE / f"{name}.zip", prefix=name)
    zip_dir(SKILLS, PORTABLE / "software-launchpad-skills.zip", prefix="skills")
    print(f"[2/3] 已打包 {len(names)} 个单技能 zip + 1 个总包")


def sync_plugin():
    if not PLUGIN_DST.exists():
        print(f"[跳过] 插件目录不存在：{PLUGIN_DST}")
        print("       先在 WorkBuddy 插件市场装一次，再重跑带 --sync-plugin 的命令")
        return
    # 目标目录是本插件独占的，可以镜像同步（会删掉源里已不存在的文件）
    shutil.rmtree(PLUGIN_DST)
    shutil.copytree(SRC.parent, PLUGIN_DST)
    print(f"[3/3] 插件已同步 -> {PLUGIN_DST}")
    print("      记得确认 .codebuddy-plugin/plugin.json 的 version 已递增，否则不会识别为更新")


def main():
    if not SRC.is_dir():
        sys.exit(f"[ERROR] 源目录不存在：{SRC}")
    sync_skills()
    build_zips()
    if "--sync-plugin" in sys.argv:
        sync_plugin()
    else:
        print("[3/3] 未同步插件目录（需要时加 --sync-plugin）")
    print("\n完成。")


if __name__ == "__main__":
    main()
