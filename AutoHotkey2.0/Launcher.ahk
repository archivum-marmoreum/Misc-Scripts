links := ["AutoPy.ahk.lnk", "DSLKeyPad.lnk", "ExecuteAll.ahk.lnk"]

startupPath := A_Startup ? A_Startup : A_StartupCommon

for link in links {
	path := startupPath "\" link
	if FileExist(path)
		Run(path)
	else if A_StartupCommon && FileExist(A_StartupCommon "\" link)
		Run(A_StartupCommon "\" link)
}

Exit