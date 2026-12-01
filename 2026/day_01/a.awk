
#run like "awk -f a.awk input  | sort -n | tail" for part A
#run like "awk -f a.awk input  | sort -nr | tail" for part B 
#use a calculator to multiply the three numbers

{
    ID[$0] += 1

}

END {
    for (x in ID){
	print(ID[x], x)
    }
}
