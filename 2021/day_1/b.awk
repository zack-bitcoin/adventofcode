{
    lines += 1
    X0 = $0
    if(lines > 2){
	R[lines-2] = X0 + X1 + X2
    }
    X2 = X1
    X1 = X0
}

END{
    for(i=2; i<=lines-2; i++){
	if(R[i] > R[i-1]){
	    sum+=1
	}
    }
    print(sum)
}
