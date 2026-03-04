# shellcheck disable=SC1071
#!/usr/bin/env python3
import sys
for arg in reversed(sys.argv[1:]):
    print(arg)