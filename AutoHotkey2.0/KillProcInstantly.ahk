processes := ["AutoHotkey.exe", "AutoHotkey32.exe", "AutoHotkey64.exe", "AutoHotkeyU32.exe", "AutoHotkeyU64.exe"]

for processName in processes {
	while ProcessExist(processName) {
		try {
			ProcessClose(processName)
			Sleep(100)
		} catch {
			try {
				Run("taskkill /F /IM " processName, , "Hide")
			} catch {
				MsgBox("Не удалось закрыть процесс: " processName, "Ошибка", "Icon!")
			}
		}
	}
}