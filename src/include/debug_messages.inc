; Use DBG_STR to define the message. Refer to debug.inc for further instructions.

; Messages SHOULD use one of these log levels:
; TRACE: Temporary messages, not to be checked in.
; DEBUG: Raw data useful for debugging.
; INFO: Standard logging level indicating something happened.
; WARN: Something unexpected happened, but there is no impact on gameplay.
; ERROR: Something happened that may cause unintended behavior noticible to the player.
; FATAL: Detected an invalid state that makes it undesirable to continue execution.
;        FATAL level messages SHOULD be followed with an infinite loop to preserve state.

IF DEF(DEBUG)

; Some examples below
;
;dbgMsgBuildTimestamp:
;    DBG_STR STRCAT("[INFO] Built at ",__ISO_8601_UTC__)
;
;dbgMsgBuildDate:
;    DBG_STR STRFMT("[INFO] Built on %u-%02u-%02u", __UTC_YEAR__, __UTC_MONTH__, __UTC_DAY__)
;
;dbgCheckFF44:
;    DBG_STR "[TRACE] Here is FF44: %($FF44)%"
;
;dbgCheckRegisters:
;    DBG_STR "[DEBUG] A %A%, BC %BC%, DE %DE%, HL %HL%"

ENDC
