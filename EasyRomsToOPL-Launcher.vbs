' ---------------------------------------------------------------------------
' EasyRomsToOPL Launcher (VBScript)
' Entrada principal: abre a GUI do PowerShell 100% invisivel (zero console).
'
' Uso: duplo-clique neste arquivo, ou pelo atalho "EasyRomsToOPL"
'      (instalador aponta os atalhos para este arquivo).
' Debug em console: cscript //NoLogo EasyRomsToOPL-Launcher.vbs
' ---------------------------------------------------------------------------
Option Explicit

Dim args, argString, i
Dim fso, scriptPath, guiScript
Dim shell, runArgs

' Repassa os argumentos recebidos para a GUI (ex.: -Drive F, -Iso <arquivos>)
Set args = WScript.Arguments
argString = ""
For i = 0 To args.Count - 1
    If args(i) <> "" Then
        If InStr(args(i), " ") > 0 Then
            argString = argString & " """ & args(i) & """"
        Else
            argString = argString & " " & args(i)
        End If
    End If
Next

Set fso = CreateObject("Scripting.FileSystemObject")
scriptPath = fso.GetParentFolderName(WScript.ScriptFullName)
guiScript  = scriptPath & "\gui\EasyRomsToOPL.GUI.ps1"

If Not fso.FileExists(guiScript) Then
    MsgBox "Nao encontrei gui\EasyRomsToOPL.GUI.ps1" & vbCrLf & _
           "Rode este arquivo de dentro da pasta do projeto.", _
           vbCritical, "EasyRomsToOPL"
    WScript.Quit 1
End If

' Chama a GUI direto (sem intermediarios): 1 unico processo powershell,
' janela 0 = escondida, sem herdar console (wscript e programa grafico).
Set shell = CreateObject("WScript.Shell")
runArgs = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & guiScript & """" & argString
shell.Run "powershell.exe " & runArgs, 0, False

WScript.Quit 0
