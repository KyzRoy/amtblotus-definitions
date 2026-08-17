#!/usr/bin/env bash
set -e

echo "=== [1/2] 正在執行 JSON Schema 驗證 ==="
# 使用 ajv 驗證 practice-definitions.json 是否符合 schema 規範
ajv validate -s shared/practice-definitions.schema.json -d shared/practice-definitions.json --spec=draft07

if [ $? -eq 0 ]; then
  echo "✅ JSON Schema 驗證成功！"
else
  echo "❌ 驗證失敗：JSON 結構不符合 Schema 規範，中止同步。"
  exit 1
fi

echo "=== [2/2] 正在同步 Definition 至各專案 ==="

# 請根據你本機的專案相對路徑調整以下目標路徑：
APP_PATH="../AmbtLotusApp/app/src/main/assets"
REACT_PATH="../react-website/src/assets/data"
GODOT_PATH="../godot-project/data"

# 複製檔案至 App (Android Assets)
if [ -d "$APP_PATH" ]; then
  cp shared/practice-definitions.json "$APP_PATH/"
  echo "  └─ [App] 已成功同步至 $APP_PATH"
fi

# 複製檔案至 React (Web Public/Data)
if [ -d "$REACT_PATH" ]; then
  cp shared/practice-definitions.json "$REACT_PATH/"
  echo "  └─ [React] 已成功同步至 $REACT_PATH"
fi

# 複製檔案至 Godot
if [ -d "$GODOT_PATH" ]; then
  cp shared/practice-definitions.json "$GODOT_PATH/"
  echo "  └─ [Godot] 已成功同步至 $GODOT_PATH"
fi

echo "=== 🎉 所有步驟執行完畢 ==="