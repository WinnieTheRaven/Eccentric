: welcome_message ( This just prints the welcome message UwUr )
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

: prompt_signal ." UwUr->" ;

variable input-buffer
input-buffer $1000 cells allot

variable end-of-buffer
input-buffer $1000 + end-of-buffer !

variable end-of-input
input-buffer end-of-input !

: printable_character?
  dup 0x20 0x7E within
  swap
  dup 0x09 =
  swap 0x0A =
  or or ;

: ingest
  begin
    key dup 0x0A = swap drop
  until ;
