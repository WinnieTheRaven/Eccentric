#include <stddef.h>
#include <string.h>

/*Strings for the byte chain descriptor*/
#define ByteChainTypeName "byte-chain"
#define ByteChainTypeNameLen strlen(ByteChainTypeName)

/*Strings for the string descriptor*/
#define StringTypeName "string"
#define StringTypeNameLen strlen(StringTypeName)

/*Strings for the error descriptor*/
#define ErrorTypeName "error"
#define ErrorTypeNameLen strlen(ErrorTypeName)

/*Strings for the errors*/
#define ErrorString0 \
  "READ ERROR: Anon!. It seems that this coalgebra coughed\n"\
  "because you wrote a non printable character in the\n"\
  "input buffer.\n"
#define ErrorStringLength0 strlen(ErrorString0)

#define ErrorString1 \
  "READ ERROR!: Anon!. It seems that this coalgebra coughed\n"\
  "because you used more close multi-line nested comment\n"\
  "tokens that the open tokens that were present.\n"
#define ErrorStringLength1 strlen(ErrorString1)

#define ErrorString2 \
  "READ ERROR!: Anon!. It seems that this coalgebra coughed\n"\
  "because you used more open multi-line nested comment\n"\
  "tokens that the close tokens that were present.\n"
#define ErrorStringLength2 strlen(ErrorString2)

#define ErrorString3 \
  "READ ERROR!: Anon!. It seems that the source is\n"\
  "equivalent to an empty string\n"
#define ErrorStringLength3 strlen(ErrorString3)

#define ErrorString4 \
  "READ ERROR!: Anon!. It seems that you wrote a string\n"\
  "but the double quotes are not written correctly\n"
#define ErrorStringLength4 strlen(ErrorString4)

typedef struct LispTypeDescriptor LispTypeDescriptor;

struct LispTypeDescriptor {
  const LispTypeDescriptor *Parent;
  const size_t SelfSize;
  const char *Name;
};

const size_t TypeDescriptorPayload =
    sizeof(size_t) + sizeof(LispTypeDescriptor *) + sizeof(char *);
  
typedef struct {
  const LispTypeDescriptor *Type;
  const size_t SelfSize;
  const int Severity;
  const char *Message;
} LispError;

const size_t ErrorPayload =
    sizeof(LispTypeDescriptor) + sizeof(size_t) + sizeof(int) + sizeof(char *);

const LispTypeDescriptor LispByteChainDescriptor = {
  &LispByteChainDescriptor,
    TypeDescriptorPayload + ByteChainTypeNameLen,
    ByteChainTypeName
};

const LispTypeDescriptor LispStringDescriptor = {
    &LispByteChainDescriptor,
    TypeDescriptorPayload + StringTypeNameLen,
    StringTypeName
};


const LispTypeDescriptor LispErrorDescriptor = {
    &LispStringDescriptor,
    TypeDescriptorPayload + ErrorTypeNameLen,
    ErrorTypeName
};

const LispError NonPrintableCharacterInREPL = {
    &LispErrorDescriptor,
    ErrorPayload + ErrorStringLength0,
    0,
    ErrorString0
};

const LispError MoreClosingCommentsThanOpen = {
    &LispErrorDescriptor,
    ErrorPayload + ErrorStringLength1,
    0,
    ErrorString1
};

const LispError MoreOpeningCommentsThanClosed = {
    &LispErrorDescriptor,
    ErrorPayload + ErrorStringLength2,
    0,
    ErrorString2
};

const LispError InputApparentlyEmpty = {
    &LispErrorDescriptor,
    ErrorPayload + ErrorStringLength3,
    0,
    ErrorString3
};

const LispError StringWithIncorrectDoubleQuotes = {
    &LispErrorDescriptor,
    ErrorPayload + ErrorStringLength4,
    0,
    ErrorString4
};
