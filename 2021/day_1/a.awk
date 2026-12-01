BEGIN {

}

{
    X = $0
    if(Y){
	if(X > Y) {
	    sum += 1
	}
    }
    Y = X
}

END {
    print(sum)
}
