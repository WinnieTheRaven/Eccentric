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

: printable_character? ( char printable? )
    0x09 swap 0x0A swap 0x20 swap 0x7E swap ( x -- tab lf sp tilde x )
    dup rot ( tab lf sp tilde x -- tab lf sp x x tilde )
    <= ( tab lf sp x x tilde -- tab lf sp x bool )
    -rot ( tab lf sp x bool -- tab lf bool sp x )
    dup rot ( tab lf bool sp x -- tab lf bool x x sp )
    >= ( tab lf bool x x sp -- tab lf bool x bool )
    rot ( tab lf bool x bool -- tab lf x bool bool )
    and ( tab lf x bool bool -- tab lf x bool )
    -rot dup -rot ( tab lf x bool -- tab bool x lf x )
    = ( tab bool x lf x  -- tab bool x bool )
    rot  ( tab bool x bool -- tab x bool bool )
    or ( tab x bool bool -- tab x bool )
    -rot ( tab x bool -- bool tab x )
    = ( bool tab x -- bool bool )
    or ( bool bool -- bool) ;