While
  Line Input "x: ", d$
  Print
  x = Val(d$)
Loop Until x > 0 And x <= 10

While
  Line Input "y: ", d$
  Print
  y = Val(d$)
Loop Until y > 0 And y <= 10


For xi = 1 To 10
  For yi = 1 To 10
    a = xi * yi
    m = 0
    If x = xi Or y = yi Then
      m = 2
    End If
    If x = xi And y = yi Then
      m = 0
    End If
    Print @((xi-1) * 25, yi * 10, m) a
  Next
Next
