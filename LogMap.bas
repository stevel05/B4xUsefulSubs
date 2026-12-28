B4J=true
Group=Default Group
ModulesStructureVersion=1
Type=StaticCode
Version=10.3
@EndOfDesignText@
'Static code module
Sub Process_Globals
	Private fx As JFX
	Private Xui As XUI
	Private mColors() As Int = Array As Int( _ 'ignore
	Xui.Color_RGB(220, 53, 69) , _ ' Coral Red
	Xui.Color_RGB(13, 110, 253) , _ ' Ocean Blue
	Xui.Color_RGB(25, 135, 84) , _ ' Emerald Green
	Xui.Color_RGB(253, 126, 20) , _ ' Amber Orange
	Xui.Color_RGB(111, 66, 193) , _ ' Deep Purple
	Xui.Color_RGB(32, 201, 151) , _ ' Teal Blue
	Xui.Color_RGB(255, 193, 7) , _ ' Bright Yellow
	Xui.Color_RGB(214, 51, 132) , _ ' Hot Pink
	Xui.Color_RGB(32, 107, 196) , _ ' Indigo
	Xui.Color_RGB(108, 117, 125)  _ ' Slate Gray
	)
	
	Private ColorIndex As Int = 0
End Sub

Public Sub ColorArr(Colors() As Int)
	mColors = Colors
End Sub


Public Sub LogMapColor(M As Map, ColorLevels As Boolean = True, LimitToLevelLT As Int = -1 )
	Dim S As String = Map2String(M,0)
	Dim L As List = Regex.Split(CRLF,S)
	Dim Level As Int
	For Each S As String In L
		If ColorLevels Or LimitToLevelLT > -1 Then
			If S.IndexOf(" ") > -1 Then
				If IsNumber(S.SubString2(0,S.IndexOf(" "))) Then
					Level = S.SubString2(0,S.IndexOf(" "))
				End If
			End If
			If ColorLevels Then
				ColorIndex = Level Mod mColors.Length
			End If
			If LimitToLevelLT > -1 And Level >= LimitToLevelLT Then Continue
		Else
			If S.Contains("***") Then ColorIndex = (ColorIndex + 1) Mod (mColors.Length)
		End If
		
		LogColor(S,mColors(ColorIndex))
	Next
End Sub

'Keys must be strings
Public Sub Map2String(M As Map, Indent As Int) As String
	
	Dim SB As StringBuilder
	SB.Initialize
	
	Dim IndentStr As StringBuilder
	IndentStr.Initialize
	
	For i = 0 To Indent -1
		IndentStr.Append(" ")
	Next
	
	For Each K As String In M.Keys
		Dim O As Object = M.Get(K)
		
		If O Is Map Then
			SB.Append((Indent / 4) & " - " & IndentStr.ToString &"*** Map: " & K & CRLF & Map2String(O, Indent + 4))
		Else If o Is List Then
			SB.Append((Indent / 4) & " - " & IndentStr.ToString &"*** List: " & K &CRLF & List2String(O, Indent + 4))
		Else
			SB.Append((Indent / 4) & " - " & IndentStr.ToString & K & " : " &  O)
			SB.Append(CRLF)
			
		End If
	Next
	
	Return SB.ToString
End Sub

Public Sub List2String(L As List, indent As Int) As String
	Dim SB As StringBuilder
	SB.Initialize
	
	
	
	Dim IndentStr As StringBuilder
	IndentStr.Initialize
	For i = 0 To indent -1
		IndentStr.Append(" ")
	Next
	
	For Each o As Object In L
		If O Is Map Then
			SB.Append((indent / 4) & " - " & IndentStr.ToString &"*** Map: " & CRLF &  Map2String(O, indent + 4))
		Else If o Is List Then
			SB.Append((indent / 4) & " - " & IndentStr.ToString &"*** List " & CRLF & List2String(O, indent + 4))
		Else
			SB.Append((indent / 4) & " - " & IndentStr.ToString & O)
			SB.Append(CRLF)
		End If
	Next
	
	Return SB.ToString
End Sub