#Requires Autohotkey v2
#SingleInstance Force


::bspdf::data:application/pdf;base64,
Hotstring("::crrdte::", (*) => CurrentDate())

CurrentDate() {
	return FormatTime(, "YYYY_M_D_H-M")
}