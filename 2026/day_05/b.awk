{
    ManyAs = split($0, A, " ")
}
END{
    tree(0, 3)
    for(key in Results){
	sum += key
    }
    print(sum)
}
function tree(n, many,     n2, i){
    for(i=1; i<=ManyAs; i++){
	n2 = button(A[i], n)
	if(n2 > 9999){n2 = n}
	if(!(Results[n2] == 1)){
	    Results[n2] = 1
	    tree(n2, many-1)
	}
    }
}
function button(s, n,      n2, a, b){
    if(s == "[bksp]"){
	n2 = substr(n, 1, length(n)-1)
	return(n2+0)
    }
    if(s == "[oct]"){
	n2 = sprintf("%o", n)
	return(n2+0)
    }
    if(substr(s, 2, 1) == "*"){
	a = substr(s, 3, length(s)-1)
	n2 = n*a
	return(n2)
    }
    if(substr(s, 2, 1) == "/"){
	a = substr(s, 3, length(s)-1)
	n2 = int(n/a)
	return(n2)
    }
    if(substr(s, 3, 1) == "-"){
	a = substr(s, 2, 1)
	b = substr(s, 5, 1)
	n = n""
	gsub(a, b, n)
	return(n)
    }
    n = n substr(s, 2, length(s)-1)
    n = n+0
    return(n)
}
