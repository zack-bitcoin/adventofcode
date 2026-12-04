{
    s = $0
    r =  min_cycle(s)
    #print("min cycle length: " r)
    sum+=r
}
END { print(sum) }
function string_length(c, n){
    if(n < 1){ return("") }
    return(c string_length(c, n-1))
}
function min_cycle(s,      i, t, b){
    for(i=1; i>0; i++){
	t = string_length(" ", i)
	b = is_cycle(t, s, 1)
	if(b){
	    return(i)
	}
    }
}
function is_cycle(pattern, string, n,      n2, p, s){
    if(n > length(string) )
	return(length(pattern))
    n2= n % length(pattern)
    if(n2 == 0)
	n2 = length(pattern)
    p = substr(pattern, n2, 1)
    s = substr(string, n, 1)

    if((p == " ") && (s == "?"))
	return(is_cycle(pattern, string, n+1))
    if(p == " "){
	pattern2 = substr(pattern, 1, n2-1) s substr(pattern, n2+1)
	return(is_cycle(pattern2, string, n+1))
    }
    if(s == "?")
	return(is_cycle(pattern, string, n+1))
    if(p == s)
	return(is_cycle(pattern, string, n+1))
    return(0)
}
