#!/bin/bash
set -e
rm -f parser.java sym.java scanner.java
rm -f scanner.java~ parser.java~ sym.java~
find . -type f -name "*.class" -delete
