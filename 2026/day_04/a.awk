{
    s = $0
    r =  min_cycle(s)
    sum+=r
}
END { print(sum) }
function string_length(c, n){
    if(n < 1){ return("") }
    return(c string_length(c, n-1))
}
function min_cycle(s,      i, t){
    for(i=1; i>0; i++){
	t = string_length(" ", i)
	if(is_cycle(t, s, 1)){ return(i) }
    }
}
function is_cycle(pattern, string, n,      n2, p, s){
    if(n > length(string) ){ return(length(pattern)) }
    n2= n % length(pattern)
    if(n2 == 0){n2 = length(pattern)}
    p = substr(pattern, n2, 1)
    s = substr(string, n, 1)
    if((!(p == " ")) && (!(s == "?")) && (!(p == s))) {return(0)}
    if((p == " ") && (!(s == "?"))){
	pattern = substr(pattern, 1, n2-1) s substr(pattern, n2+1)
    }
    return(is_cycle(pattern, string, n+1))
}
