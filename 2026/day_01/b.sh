#awk -f a.awk input  | sort -nr | tail

cat input | sort | uniq -c | sort -rn | tail -n 3 |  awk 'BEGIN {x = 1} { x *= $2} END {print x}'
