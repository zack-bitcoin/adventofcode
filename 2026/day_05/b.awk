{
    ManyButtons = split($0, Buttons, " ")
}
END{
    tree(0, 3)
    for(key in Results){
	sum += key
    }
    print(sum)
}
function tree(n, many,     n2, i){
    for(i=1; i<=ManyButtons; i++){
	n2 = button(Buttons[i], n)
	if(n2 > 9999){n2 = n}
	if(!(Results[n2] == 1)){
	    Results[n2] = 1
	    tree(n2, many-1)
	}
    }
}
function button(s, n){
    if(s == "[bksp]"){
	return(substr(n, 1, length(n)-1)+0)
    }
    if(s == "[oct]"){
	return(sprintf("%o", n)+0)
    }
    if(substr(s, 2, 1) == "*"){
        return(n*substr(s, 3, length(s)-1))
    }
    if(substr(s, 2, 1) == "/"){
	return(int(n/substr(s, 3, length(s)-1)))
    }
    if(substr(s, 3, 1) == "-"){
	gsub(substr(s, 2, 1), substr(s, 5, 1), n)
	return(n)
    }
    return((n substr(s, 2, length(s)-1))+0)
}
