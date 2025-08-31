PLAYER_A=1
PLAYER_B=2
DRAW=3

Dim board(3,3)
Dim current_player = PLAYER_A

Sub draw(player, x, y)
  Local px = x*106
  Local py = y*106

  If player = PLAYER_A Then
    Line px+10, py+10, px+86,py+86
    Line px+10,py+86,px+86,py+10
  Else
    Local c = (106-20)/2
    Circle px+10+c, py+10+c, c
  End If
End Sub


Function has_won()
   has_won = 0
   curp = current_player
   If board(0,0) = curp Then
     If board(1,1) = curp Then
       If board(2,2) = curp Then
         has_won = current_player
       End If
     End If
   End If
   If board(0,2) = curp Then
     If board(1,1) = curp Then
       If board(2,0) = curp Then
         has_won = current_player
       End If
     End If
   End If

   For xi = 0 To 3
     row = 0
     col = 0
     For yi = 0 To 3
       If board(xi,yi)=curp Then
         row = row + 1
       End If
       If board(yi,xi)=curp Then
         col = col + 1
       End If
     Next
     If row=3 Or col=3 Then
       has_won = curp
     End If
   Next
End Function

d$ = ""

CLS
Line 0,106,320,106
Line 0,212,320,212
Line 106,0,106,320
Line 212,0,212,320

For xi = 0 To 3
  For yi = 0 To 3
    t=((xi*3)+yi)+1
    Text (xi*106)+5, (yi*106)+5,Str$(t)
  Next
Next

Do
  d$ = Inkey$
  w = 0
  v = Val(d$)
  If v > 0 Then
    v1% = v - 1
    cx% = Fix(v1% / 3)
    cy% = v1% Mod 3

    If board(cx%,cy%) = 0 Then
      board(cx%,cy%) = current_player
      draw current_player, cx%, cy%
      w = has_won()
      If current_player = PLAYER_A Then
        current_player = PLAYER_B
      Else
        current_player = PLAYER_A
      End If
    End If
  End If
Loop Until Instr(d$, "q")>0 Or w > 0

If w = PLAYER_A Then
   Text 100, 100, "Player X wins!"
Else If w = PLAYER_B Then
   Text 100, 100, "Player O wins!"
End If
