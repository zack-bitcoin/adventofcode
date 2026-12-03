{
    width = length($0)
    Line[NR] = $0
    #print($0)
}
END {
    height = NR
    sum = 0
    count_squares()
    print(sum)
}

function count_squares(i, j, i2, j2){
    #point 2 always downwards from point 1
    #point 2 never rightwards from point 1
    for(i=1; i<height; i++){
	print("progress is " i " out of " height)
	for(j=1; j<width; j++){
	    l1 = Line[i]
	    letter1 = substr(l1, j, 1)
	    if(letter1 == "#"){
		for(i2=i+1; i2<=height; i2++){
		    for(j2=1; j2<=j; j2++){
			count_square(i, j, i2, j2)
		    }
		}
	    }
	}
    }
}
function count_square(i, j, i2, j2,     di, dj, i3, j3, i4, j4){
    di = i2-i#i2 = i+di #di always positive
    dj = j2-j#j2 = j+dj #dj never positive
    i3 = i - dj
    j3 = j + di
    i4 = i - dj + di
    j4 = j + dj + di
    letter2 = substr(Line[i2], j2, 1)
    if(letter2 == "#"){
	letter3 = substr(Line[i3], j3, 1)
	if(letter3 == "#"){
	    letter4 = substr(Line[i4], j4, 1)
	    if(letter4 == "#"){
		sum += 1
	    }
	}
    }
}
