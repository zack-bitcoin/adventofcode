{
    ManyButtons = split($0, Buttons, " ")
}
END{
    tree(0, 3)
    for(key in Results){ sum += key }
    print(sum)
}
function tree(n, many,     n2, i){
    if(many == 0){ return(0) }
    for(i=1; i<=ManyButtons; i++){
	n2 = button(Buttons[i], n)
	Results[n2] = 1
	tree(n2, many-1)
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
    } #else it is number key
    return((n substr(s, 2, length(s)-1))+0)
}
