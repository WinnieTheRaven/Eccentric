: welcome-message ( This just prints the welcome message UwUr )
    .\" Hi, Anon!. This is the Eccentric-Winter compiler.\n"
    .\" A compiler for the Eccentric programming language.\n"
    .\" I hope that you find this system interesting and\n"
    .\" someday useful.\n"
    .\" The Eccentric-Winter compiler is free software under\n"
    .\" the GPL 3 licence.\n"
    .\" Enjoy! UwUr.\n"
    .\" Eccentric\n"
    .\"       __\n"
    .\"     ¨¨)°\\\n"
    .\"    ./~~\\\\~~\\.\n"
    .\"    _///||\\\\\\_\n"
    .\"   //¨¨/¨/¨¨¨\\\\\n"
    .\"   ---(`(`----- ::WVJ\n"
    .\" Hacking with me, anon?.\n\n\n\n" ;

: prompt-signal ." UwUr->" ;

variable input-buffer
input-buffer $1000 cells allot

variable end-of-buffer
input-buffer $1000 + end-of-buffer !

variable end-of-input
input-buffer end-of-input !

: printable-character?
  dup $20 $7E within
  swap
  dup $09 =
  swap $0A =
  or or ;

: ingest
   begin
      key dup printable-character?
      swap dup $0A =
      swap -rot
      if
	  if
	      print_error
	  else
	      end-of-input x@ end-of-buffer x@ <=
	      if
		  overflow-error
	      else
		  end-of-input x@ c!
		  1 end-of input +!
	      then
	  then
      else
	  swap drop
      then
  until ;
