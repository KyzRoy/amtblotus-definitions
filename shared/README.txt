# amtblotus-definitions

## 用途
- 提供 App / React / Godot 三個系統共用的 Practice 定義與 JSON Schema。
- 此 Repo 為 Single Source of Truth (SSOT)，不開放外部使用。

## 檔案說明
- **`practice-definitions.json`**：SSOT 正式定義檔。所有系統都應以此為準，嚴禁各自維護不同版本。
- **`practice-definitions.schema.json`**：JSON Schema 驗證檔，用於 CI/CD 及開發階段做欄位與型別結構驗證。

## 維護與變更規範
1. **修改定義**：
   - 先更新 `practice-definitions.json`。
   - 若欄位結構、型別有變更，必須同步更新 `practice-definitions.schema.json`。
   - Commit message 請明確標註變更（例如：`feat: add field durationSeconds`）。

2. **跨系統整合**：
   - 讀取 JSON 前，建議透過 Schema 驗證。
   - 避免在各端硬編碼 (Hardcode) 欄位名稱，請統一使用常數或強型別 Mapping。

3. **版本與相容性**：
   - 若有刪除欄位、修改資料型別等破壞性變更 (Breaking Change)，請升級 `schemaVersion` 並在 Commit 標註 `[BREAKING]`。

## 關聯系統與維護者
- **相關系統**：AmbtLotusApp (Android) / react-website / Godot
- **維護者**：AmbtLotus Team