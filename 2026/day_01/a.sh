#awk -f program.awk example  | sort -n | tail
#awk -f program.awk input  | sort -n | tail

cat input | sort | uniq -c | sort -n | tail -n 3 |  awk 'BEGIN {x = 1} { x *= $2} END {print x}'
