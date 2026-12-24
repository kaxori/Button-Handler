import expect show *

import ..src.button_handler

main:
  // There are no GPIO pins on the host, but the default arguments must work.
  e := catch: ButtonService --gpio=0 --low-active
  expect-not-equals "AS_CHECK_FAILED" e
  print "error: $e"
