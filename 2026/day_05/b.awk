BEGIN{

}

{
    ManyAs = split($0, A, " ")
}

END{
    #Results[0] = 1
    #a = button("[9]", 0)
    #b = button("[oct]", a)
    #c = button("[/2]", b)
    #print(a, b, c)
    #exit
    tree(0, 3)
    for(key in Results){
	#print(key, Results[key])
	sum += key
    }
    print(sum)
}

function tree(n, many,     n2, i){
    if(many > 1){
	print("tree " n, many)
    }
#    if(many == 0){
#	return(0)
#    }
    for(i=1; i<=ManyAs; i++){
	n2 = button(A[i], n)
	if(n2 > 9999){
	    n2 = n
	}
	if(1 &&(Results[n2] == 1)){
	    print("already have " n, n2)
	} else {
	    print("continue with " n2)
	    Results[n2] = 1
	    tree(n2, many-1)
	}
    }
}

function button(s, n,      n2, a, b){
    #print("button " s)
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
