BEGIN{
    sum = 0
}
{
    width = length($0)
    Line[NR] = $0
}
END {
    height = NR
    count_squares()
    print("sum: " sum)
}
function count_squares(){
    for(i = 1; i<width; i++)
	z = Line[x]
	for(j=1; j<height; j++)
	    if((substr(z, j, 1) == "#"))
		for(r=1; r<=(width+height-i-j); r++)
		    if(count_square(i, j, r))
			sum += 1
}
function count_square(x, y, s){
    z2 = Line[x+s]
    if(!(substr(z2, y, 1) == "#")){return(0)}
    if(!(substr(z,y+s, 1) == "#")){return(0)}
    if(!(substr(z2, y+s, 1) == "#")){return(0)}
    return(1)
}
