{s = s $0}
END {
    print(min_cycle(s)) }
function string_length(c, n){
    if(n < 1){ return("") }
    return(c string_length(c, n-1))
}
function min_cycle(s,      Pattern, i, t, b){
    for(i=1; i>0; i++){
	b = is_cycle(Pattern, i, s, 1)
	if(b){ return(i) }
	delete Pattern
    }
}
function is_cycle(Pattern, lp, string, n){
    n2 = n
    ls = length(string)
    while(1 == 1){
	if(n > ls ) {return(lp)}
	p = Pattern[n2]
	p2 = Pattern[n2]
	q = substr(string, n, 1)
	if(!(q == "?")){
	    if((p) && (!(p == q))) {
	#the pattern has a contradition, so this size of cycle is not possible.
		return(0)}
	    if((!p)){
	#filling in one more letter in the pattern.
		Pattern[n2] = q
	    }
	}
	n+=1
	n2+=1
	if(n2>lp){n2=1}
    }
}
