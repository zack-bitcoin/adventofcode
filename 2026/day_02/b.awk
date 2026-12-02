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
    if(a == b){ return(0) }
    a2 = a + 1
    if(a2 > 6) { a2 = a2 % 6 }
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
    sum = 0
    for(i=1; i<=6; i++){
	sum += Pos[i]
    }
    sum *= 6
    sum -= 5
    print(sum)
}
