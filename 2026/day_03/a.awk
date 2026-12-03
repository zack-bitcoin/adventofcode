BEGIN{
    sum = 0
}

{
    width = length($0)
    Line[NR] = $0
    print($0)
}

END {
    height = NR
    count_squares()
    #print("end")
    #print(count_square(3, 3, 2))
    print("sum: " sum)
}


function count_squares(){
    for(i = 1; i<width; i++){
	for(j=1; j<height; j++){
	    for(r=1; r<=(width+height-i-j); r++){
		if(count_square(i, j, r)){
		    print(i, j, r)
		    sum += 1
		}
	    }
	}
    }
}

function count_square(x, y, s){
    #print(x, y, s)
    z = Line[x]
    z2 = Line[x+s]
    letter1 = substr(z, y, 1)
    letter2 = substr(z2, y, 1)
    letter3 = substr(z, y+s, 1)
    letter4 = substr(z2, y+s, 1)
    #print("xz ", x, z, "l1: ", letter1, "l2: ", letter2, "l3: ", letter3, "l4: ", letter4)
    return ((letter1 == letter2) && (letter2 == letter3) && (letter3 == letter4) && (letter4 == "#"))
}
