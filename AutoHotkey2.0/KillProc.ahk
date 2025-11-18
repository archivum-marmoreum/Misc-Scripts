#Requires AutoHotkey v2.0

^!F12:: {
	KillAllAHK()
}

KillAllAHK() {
	processes := ["AutoHotkey.exe", "AutoHotkey32.exe", "AutoHotkey64.exe", "AutoHotkeyU32.exe", "AutoHotkeyU64.exe"]
	killedCount := 0

	for processName in processes {
		while ProcessExist(processName) {
			try {
				ProcessClose(processName)
				killedCount++
				Sleep(100)
			} catch {
				try {
					Run("taskkill /F /IM " processName, , "Hide")
					killedCount++
				} catch {
					MsgBox("Не удалось закрыть процесс: " processName, "Ошибка", "Icon!")
				}
			}
		}
	}

	if (killedCount > 0) {
		MsgBox("Закрыто процессов AHK: " killedCount, "Готово", "T1")
		ExitApp()
	} else {
		MsgBox("Активных процессов AHK не найдено", "Информация", "T2")
		ExitApp()
	}
}