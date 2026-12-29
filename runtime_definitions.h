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

LispTypeDescriptor LispStringDescriptor= {};

LispTypeDescriptor LispErrorDescriptor = {};
