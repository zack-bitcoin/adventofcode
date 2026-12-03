{
    width = length($0)
    for(i=1; i<=length($0); i++)
	Letter[NR][i] = substr($0, i, 1)
}
END {
    height = NR
    sum = 0
    count_squares()
    print(sum)
}
function count_squares(i, j, i2, j2,     letter1){
    #point 2 always downwards from point 1
    #point 2 never rightwards from point 1
    for(i=1; i<height; i++){
	print("progress " i " / " height)
	for(j=1; j<width; j++)
	    if(Letter[i][j] == "#")
		for(i2=i+1; i2<=height; i2++)
		    for(j2=1; j2<=j; j2++)
			count_square(i, j, i2, j2)
    }}
function count_square(i, j, i2, j2,     di, dj, letter3, letter4){
    di = i2-i#i2 = i+di #di always positive
    dj = j2-j#j2 = j+dj #dj never positive
    if(Letter[i2][j2] == "#")
	if(Letter[i-dj][j+di] == "#")
	    if(Letter[i-dj+di][j+dj+di] == "#")
		sum += 1
}
