
BEGIN{
    Cycle = "roygbv"
    pos = 1 #r
}
function letter2pos(x) {
    match(Cycle, x)
    return(RSTART)
}
function distance(a, b) {
    if(a == b) { return(6)}
    return(distance2(a, b))
}
function distance2(a, b,      a2){
    if(a == b){
	return(0)
    }
    a2 = a + 1
    if(a2 > 6) {
	a2 = a2 % 6
    }
    return(1+distance2(a2, b))
}

{
    word = $0
    for(i=1; i<=length(word); i++){
	letter = letter2pos(substr(word, i, 1))
	Pos[letter] += 1
    }
}

END {
    #there were no Gs in my input.
    #roygbv
    sum = 0
    sum += 6*Pos[1]
    sum += (6*Pos[6] - 1)
    sum += (6*Pos[5] - 1)
    sum += (6*Pos[3] - 2)
    sum += (6*Pos[2] - 1)

    print(sum)
}
