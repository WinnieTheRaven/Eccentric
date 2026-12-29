typedef struct {
  const struct LispTypeDescriptor *ParentType;
  const size_t TypeSelfSize;
  const char *TypeNameStart;
  const char *TypeNameEnd;
} LispTypeDescriptor;
  
typedef struct {
  const LispTypeDescriptor *ErrorType;
  const size_t ErrorSize;
  const int severity;
  const char *KaomojiStart;
  const char *KaomojiEnd;
  const char *ErrorMessageStart;
  const char *ErrorMessageEnd;
} LispError;

LispTypeDescriptor LispByteChainDescriptor = {
  LispByteChainDescriptor,
  sizeof(size_t) +
  sizeof(LispTypeDescriptor*) +
  2 * sizeof(char*) +
  (size_t) (LispStringDescriptor->TypeNameEnd -
	    LispStringDescriptor->TypeNameStart),
  "byte-chain",
  (LispStringDescriptor->TypeNameStart)+10
};

LispTypeDescriptor LispStringDescriptor = {
  LispByteChainDescriptor,
  sizeof(size_t) +
  sizeof(LispTypeDescriptor*) +
  2 * sizeof(char*) +
  (size_t) (LispStringDescriptor->TypeNameEnd -
	    LispStringDescriptor->TypeNameStart),
  "string",
  (LispStringDescriptor->TypeNameStart)+6
};

LispTypeDescriptor LispErrorDescriptor = {};
