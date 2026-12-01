VERSION 5.00
Begin VB.Form Form1 
   Caption         =   "Form1"
   ClientHeight    =   3015
   ClientLeft      =   120
   ClientTop       =   465
   ClientWidth     =   4560
   LinkTopic       =   "Form1"
   ScaleHeight     =   3015
   ScaleWidth      =   4560
   StartUpPosition =   3  'Windows Default
   Begin VB.Timer Timer1 
      Left            =   600
      Top             =   720
   End
End
Attribute VB_Name = "Form1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Dim yt1 As Single, yt2 As Single
Dim xt As Single
Dim mundur As Boolean
Dim xmata As Single
Dim bgr As Single, bgg As Single, bgb As Single
Private Sub Form_Load()
    bgr = 0: bgg = 0: bgb = 0
    Me.AutoRedraw = True
    Me.BackColor = RGB(bgr, bgg, bgb)
    Me.DrawWidth = 4
    Me.WindowState = 2
    Form1.ScaleMode = 3
    
    Timer1.Interval = 100
    Timer1.Enabled = True
    
    yt1 = 500
    yt2 = 0
    xt = 0
End Sub
Private Sub Timer1_Timer()
    Me.Cls
    Inky
    
    If mundur = False Then
        Mata1
    ElseIf mundur = True Then
        Mata2
    End If
    
    If xt <= 900 And mundur = False Then
        xt = xt + 25
    ElseIf xt >= 900 Then
        mundur = True
        xt = xt - 25
    ElseIf xt <= 900 And mundur = True Then
        xt = xt - 25
    End If
    
    If xt <= 0 Then
        mundur = False
    End If
    
    If yt1 = 500 And yt2 = 0 Then
        yt1 = 0
        yt2 = 500
    ElseIf yt1 = 0 And yt2 = 500 Then
        yt1 = 500
        yt2 = 0
    End If
End Sub
Private Sub Inky()
' Karakter Inky dari Pacman
    ' Badan
    Me.Line (100 + xt, 220)-(420 + xt, 380), RGB(70, 191, 238), BF
    Me.Line (120 + xt, 160)-(400 + xt, 220), RGB(70, 191, 238), BF
    Me.Line (145 + xt, 140)-(375 + xt, 160), RGB(70, 191, 238), BF
    Me.Line (170 + xt, 120)-(350 + xt, 140), RGB(70, 191, 238), BF
    Me.Line (215 + xt, 100)-(305 + xt, 120), RGB(70, 191, 238), BF
    
    ' Kaki 1
    Me.Line (145 + xt, 340 + yt1)-(170 + xt, 360 + yt1), RGB(bgr, bgg, bgb), BF
    Me.Line (120 + xt, 360 + yt1)-(195 + xt, 380 + yt1), RGB(bgr, bgg, bgb), BF
    
    Me.Line (240 + xt, 340 + yt1)-(285 + xt, 380 + yt1), RGB(bgr, bgg, bgb), BF
    
    Me.Line (360 + xt, 340 + yt1)-(380 + xt, 360 + yt1), RGB(bgr, bgg, bgb), BF
    Me.Line (335 + xt, 360 + yt1)-(400 + xt, 380 + yt1), RGB(bgr, bgg, bgb), BF
    
    ' Kaki 2
    Me.Line (100 + xt, 360 + yt2)-(120 + xt, 380 + yt2), RGB(bgr, bgg, bgb), BF
    
    Me.Line (195 + xt, 340 + yt2)-(220 + xt, 360 + yt2), RGB(bgr, bgg, bgb), BF
    Me.Line (170 + xt, 360 + yt2)-(240 + xt, 380 + yt2), RGB(bgr, bgg, bgb), BF
    
    Me.Line (310 + xt, 340 + yt2)-(335 + xt, 360 + yt2), RGB(bgr, bgg, bgb), BF
    Me.Line (285 + xt, 360 + yt2)-(355 + xt, 380 + yt2), RGB(bgr, bgg, bgb), BF
    
    Me.Line (400 + xt, 360 + yt2)-(420 + xt, 380 + yt2), RGB(bgr, bgg, bgb), BF
End Sub
Private Sub Mata1()
' Mata maju
    Me.Line (195 + xt, 160)-(240 + xt, 260), RGB(255, 255, 255), BF
    Me.Line (170 + xt, 180)-(260 + xt, 240), RGB(255, 255, 255), BF
    Me.Line (220 + xt, 200)-(260 + xt, 240), RGB(6, 84, 101), BF
    
    Me.Line (195 + 140 + xt, 160)-(240 + 140 + xt, 260), RGB(255, 255, 255), BF
    Me.Line (170 + 140 + xt, 180)-(260 + 140 + xt, 240), RGB(255, 255, 255), BF
    Me.Line (220 + 140 + xt, 200)-(260 + 140 + xt, 240), RGB(6, 84, 101), BF
End Sub
Private Sub Mata2()
' Mata mundur
    Me.Line (145 + xt, 160)-(190 + xt, 260), RGB(255, 255, 255), BF
    Me.Line (120 + xt, 180)-(210 + xt, 240), RGB(255, 255, 255), BF
    Me.Line (120 + xt, 200)-(160 + xt, 240), RGB(6, 84, 101), BF
    
    Me.Line (145 + 140 + xt, 160)-(190 + 140 + xt, 260), RGB(255, 255, 255), BF
    Me.Line (120 + 140 + xt, 180)-(210 + 140 + xt, 240), RGB(255, 255, 255), BF
    Me.Line (120 + 140 + xt, 200)-(160 + 140 + xt, 240), RGB(6, 84, 101), BF
End Sub















