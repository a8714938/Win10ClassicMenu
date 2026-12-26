已做好兩個 BAT 檔，直接雙擊執行即可，不需要用系統管理員身分開啟。
執行後，按 Ctrl + Shift + Esc 開啟工作管理員，對「Windows 檔案總管」按右鍵 →「重新啟動」，或直接重新開機。BAT 不會自動關閉檔案總管，方便你先完成手邊的檔案操作。
| BAT 檔                   | 用途                                                        |
| ----------------------- | --------------------------------------------------------- |
| Enable_Classic_Menu.bat | 將 Win11 右鍵選單改成 Win10 傳統樣式，套用前面提到的兩個登錄機碼。 |
| Restore_Win11_Menu.bat  | 移除這兩項設定，還原 Win11 預設右鍵選單。                          |

要讓 Windows 11 的檔案總管「按右鍵就直接顯示 Windows 10 傳統選單」，可以修改目前帳號的登錄檔，不必安裝軟體，也不用以系統管理員身分執行。若只是偶爾要用，按住 **Shift** 再點滑鼠右鍵即可，不必改設定。 [learn.microsoft](https://learn.microsoft.com/en-us/answers/questions/2287432/article-restore-old-right-click-context-menu-in-wi)

## 將傳統右鍵選單設為預設

1. 按 `Win + R`，輸入 `cmd`，按 Enter。
2. 先貼上這行指令，按 Enter： [learn.microsoft](https://learn.microsoft.com/en-us/answers/questions/2287432/article-restore-old-right-click-context-menu-in-wi)

   ```cmd
   reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /ve /f
   ```

3. 按 `Ctrl + Shift + Esc` 開啟工作管理員，找到「Windows 檔案總管」，按右鍵選「重新啟動」。也可以直接重新開機。 [learn.microsoft](https://learn.microsoft.com/en-us/answers/questions/2287432/article-restore-old-right-click-context-menu-in-wi)
4. 在檔案總管對檔案按右鍵確認。若仍顯示新版選單，部分較新的 Windows 11 組建需要再加下面這個機碼，執行後再重啟檔案總管一次。 [learn.microsoft](https://learn.microsoft.com/en-us/answers/questions/2287432/article-restore-old-right-click-context-menu-in-wi)

   ```cmd
   reg add "HKCU\Software\Classes\CLSID\{51668040-5e31-4023-bbe3-149163bd80f1}\InprocServer32" /ve /f
   ```

## 還原 Windows 11 新版選單

如果上述機碼是你為了這次修改才新增的，在 `cmd` 執行對應的刪除指令，再重啟檔案總管。只加過第一個，就只執行第一行。 [github](https://github.com/DvirEzra/Restore-old-Right-click-Context-menu-in-Windows-11)

```cmd
reg delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f
reg delete "HKCU\Software\Classes\CLSID\{51668040-5e31-4023-bbe3-149163bd80f1}" /f
```

這是登錄檔調整，不是 Windows 保證支援的切換開關。如果兩個機碼都加了仍無效，或日後更新讓它失效，仍可用 `Shift + 右鍵`，或點選新版選單底部的「顯示其他選項」。 [learn.microsoft](https://learn.microsoft.com/en-us/answers/questions/2287432/article-restore-old-right-click-context-menu-in-wi)
