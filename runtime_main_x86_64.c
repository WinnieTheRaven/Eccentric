#include <stdio.h>
#include <stdint.h>
#include <stddef.h>
#include "runtime_definitions.h"
#include <stdbool.h>

/*Since I'm not a C expert I must keep this note
 uint8_t: unsigned byte
int8_t: signed byte*/

#define welcome_message \
  "Hi, Anon!. This is the Eccentric-Winter compiler.\n"	\
  "A compiler for the Eccentric programming language.\n"\
  "I hope that you find this system interesting and "\
  "someday useful.\nThe Eccentric-Winter compiler is "\
  "free software under the GPL 3 licence.\nEnjoy! UwUr."\
  "\nEccentric\n       	__\n      ¨¨)°\\\n     ./~~\\"\
  "\\~~\\.\n     _///||\\\\\\_\n    //¨¨/¨/¨¨¨\\\\\n    "\
  "---(`(`----- ::WVJ\nHacking with me, anon?.\n\n\n\n"

#define prompt_signal "UwUr->"
#define input_buffer_length 0x1000u

static char input_buffer[input_buffer_length] = {0};
static char *input_buffer_end = input_buffer + input_buffer_length;
static char *end_of_input;

extern void print_severity(const LispError *E) {
  int CurrSev = (*E).Severity;
  switch (CurrSev) {
  case 0:
    printf("%s", "SEVERITY: Fully recoverable. Don't worry UwUr\n");
    break;
  default:
    printf("%s", "SEVERITY: Fully recoverable. Don't worry UwUr\n");
    break;
  }
};

extern void print_error(const LispError *E) {
  printf("%s", (*E).Message);
  print_severity(E);
};

extern bool is_printable(char *l) {
  int n = (int) *l;
  if (n == 0x09) {
    return true;
  } else if (n == 0x0A) {
    return true;
  } else if (n >= 0x20 && n <= 0x7E) {
    return true;
  } else {
    return false;
  }
};

extern char *ingest(char *BufferStart, char *BufferEnd) {
  char *index = BufferStart;
  char ReadChar = 0x20;
  while (index <= BufferEnd &&
         ReadChar != 0x0A &&
         is_printable(&ReadChar) == true) {
    ReadChar = getchar();
    *index = ReadChar;
    index++;
  }
  if (is_printable(&ReadChar) != true) {
    print_error(&NonPrintableCharacterInREPL);
    index--;
    *index = 0x00;
  }
  return index;
};

extern void copy_char_and_advance(char *i, char *s) {
  *i = *s;
  i++;
  s++;
};

extern char* eat_semicolon_comments(char *s, char *e) {
  char *i = s;
  int qf = 0;
  int sf = 0;
  int bf = 0;
  while (s <= e) {
    if (*s == ';' && qf == 0) {
      sf = 1;
    } else if (*s == '\"' && sf == 0) {
      qf = 1;
    } else if (*s == '\n' && sf == 1) {
      sf = 0;
    }
    if (*s == ';' && f == 0) {
      while (*s != 0x0A && s <= e) s++;
    } else if (*s == 0x22) {
      f = 1;
      copy_char_and_advance(i, s);
      while (*s != 0x22 && *(s - 1) != 0x5C && s <= e) {
        if (*s != 0x22 && *(s - 1) != 0x5C) f = 0;
        copy_char_and_advance(i, s);
      }
    } else copy_char_and_advance(i, s);
  }
  if (f == 0) {
    return i;
  } else {
    print_error(&StringWithIncorrectDoubleQuotes);
    return s;
  }
};

int main() {
  printf("%s", welcome_message);
  printf("%s", prompt_signal);
  end_of_input = ingest(input_buffer,input_buffer_end);
  fwrite(input_buffer,1,end_of_input - input_buffer,stdout);
  return 0;
};
