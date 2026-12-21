#!/usr/bin/env zsh
# Print a quick visual check of the current terminal theme:
# the 16 ANSI colours, the four Monaspace faces, and some realistic output.

names=(black red green yellow blue magenta cyan white)
print "\nANSI palette (normal / bright, as text and as background)"
for i in {0..7}; do
  printf "  %-8s \e[3%dm■ normal\e[0m  \e[9%dm■ bright\e[0m   \e[4%dm   \e[0m\e[10%dm   \e[0m\n" \
    $names[i+1] $i $i $i $i
done

print "\nFaces"
print "  regular      Xenon    The quick brown fox -> 0O 1lI {} != =>"
print "  \e[1mbold         Krypton  The quick brown fox -> 0O 1lI {} != =>\e[0m"
print "  \e[3mitalic       Radon    The quick brown fox -> 0O 1lI {} != =>\e[0m"
print "  \e[1;3mbold-italic  Neon     The quick brown fox -> 0O 1lI {} != =>\e[0m"
print "  \e[2mdim (faint)           The quick brown fox\e[0m"

print "\nRealistic output"
print "  \e[1mdiff --git a/theme.toml b/theme.toml\e[0m"
print "  \e[36m@@ -12,3 +12,4 @@\e[0m"
print "  \e[31m- background = \"#ffffff\"\e[0m"
print "  \e[32m+ background = \"#fdfcfa\"\e[0m"
print "  \e[1;34msrc/\e[0m  \e[1;32mbuild.sh*\e[0m  \e[36mlink@\e[0m  README.md"
print "  \e[33mwarning:\e[0m unused variable \e[1m\`x\`\e[0m   \e[31;1merror:\e[0m expected \`;\`"
print "  \e[35mtests/test_theme.py\e[0m::test_contrast \e[32mPASSED\e[0m \e[90m(0.02s)\e[0m"
print "  \e[7m selected / reversed \e[0m  \e[4munderlined link\e[0m\n"
