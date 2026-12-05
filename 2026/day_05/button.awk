function button(s, n){
    if(s == "[bksp]"){
	n = substr(n, 1, length(n)-1)+0
    } else if(s == "[oct]"){
	n = sprintf("%o", n)+0
    } else if(substr(s, 2, 1) == "*"){
        n = n*substr(s, 3, length(s)-1)
    } else if(substr(s, 2, 1) == "/"){
	n = int(n/substr(s, 3, length(s)-1))
    } else if(substr(s, 3, 1) == "-"){
	gsub(substr(s, 2, 1), substr(s, 5, 1), n)
    } else {
        n = (n substr(s, 2, length(s)-1))+0
    }
    return(n)
}
