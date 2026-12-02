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

function doit(s,    l, i, next_letter, next_p) {
    l = length(s)
    for(i=1; i<= l; i++){
	next_letter = substr(s, i, 1)
	next_p = letter2pos(next_letter)
	sum += distance(pos, next_p)
	pos = next_p
    }
}

{
    doit($0)
}

END{
    print(sum)
}
