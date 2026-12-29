#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include "runtime_definitions.h"
#include <stdbool.h>

#define input_buffer_length 0x1000u
/*Since I'm not a C expert I must keep this note
 uint8_t: unsigned byte
int8_t: signed byte*/

const char *welcome_message =
    "Hi, Anon!. This is the Eccentric-Winter compiler.\nA "
    "compiler for the Eccentric programming language.\nI "
    "hope that you find this system interesting and "
    "someday useful.\nThe Eccentric-Winter compiler is "
    "free software under the GPL 3 licence.\nEnjoy! UwUr."
    "\nEccentric\n       	__\n      ¨¨)°\\\n     ./~~\\"
    "\\~~\\.\n     _///||\\\\\\_\n    //¨¨/¨/¨¨¨\\\\\n    "
    "---(`(`----- ::WVJ\nHacking with me, anon?.\n\n\n\n";

const char *prompt_signal = "UwUr->";
static char input_buffer[input_buffer_length] = {0};
static int buffer_offset = 0;
static char *end_of_input = input_buffer;

extern bool is_printable(char *l) {
  if (*l == 0x09 || *l == 0x0A || *l >= 0x20 || *l <= 0x7E) {
    return true;
  } else {
    return false;
  }
};

extern char* eat_semicolon_comments(char *s, char *e) {
  char *i = s;
  int f = 0;
  while (s <= e) {
    if (is_printable(s) == true) {
      if (*s == ';') {
	while (*s != 0x0A && s <= e) {
	  s++;
	}
      } else {
	if (*s == 0x22) {
          f = 1;
          *i = *s;
          i++;
          s++;
	  while (*s != 0x22 && *(s - 1) != 0x5C && s <= e) {
	    if (*s != 0x22 && *(s - 1) != 0x5C) {
	      f = 0;
	    }
	    *i = *s;
	    i++;
	    s++;
	  }
	} else {
	  *i = *s;
	  i++;
	  s++;
	}
      }
    } else {
    }
  }
  if (f == 0) {
    return i;
  } else {
    
  }
};

int main() {
  printf("%s", welcome_message);
  printf("%s", prompt_signal);
  scanf("%s%n", input_buffer, &buffer_offset);
  end_of_input = input_buffer + buffer_offset;
  end_of_input = eat_semicolon_comments(input_buffer, end_of_input);
  printf("%s", input_buffer);
  return 0;
};
