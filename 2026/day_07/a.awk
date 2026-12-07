{
    ID = $1
    Lines[ID] = $0
}

END {
    print(value("SHOVEL"))
    #print(value("PBCT"))
#MSMWW is -14,-68
}

function value(key,      line, a, b, r, delta, L) {
    if(!(key)){
	print("unknown key " key)
	exit
    }
    print("value " key)
    if(!(key in Lines)){
	print("key not in lines " key)
	exit
    }
    line = Lines[key]
    split(line, L, " ")
    if(key in Values){
	print("in values")
	return(Values[key])
    }
    if(match(line, /at/)){
	print("at line " L[4])
	print(key " is " L[4])
	Values[key] = L[4]
	return(L[4])
    }
    if(match(line, /between/)){
	print("between line, " L[4], L[6])
	a = value(L[4])
	b = value(L[6])
	r = middle(a, b)
	print(key " is " r)
	Values[key] = r
	return(r)
    }
    print("sum line")
    delta = L[3]
    a = value(L[5])
    r = sum(a, delta)
    print(key " is " r)
    Values[key] = r
    return(r)
}
function sum(a, delta,      A, D, sign1, sign2, r1, r2){
    split(a, A, ",")
    split(delta, D, ",")
    sign1 = substr(D[1], 1, 1)
    sign2 = substr(D[2], 1, 1)
    if(sign1 == "+"){
	r1 = A[1] + substr(D[1], 2)
    } else if (sign1 == "-"){
	r1 = A[1] - substr(D[1], 2)
    }
    if(sign2 == "+"){
	r2 = A[2] + substr(D[2], 2)
    } else if (sign2 == "-"){
	r2 = A[2] - substr(D[2], 2)
    }
    print(a " plus " delta " equals " r1 "," r2)
    return(r1 "," r2)
}
function middle(a, b,        r1, r2){
    split(a, A, ",")
    split(b, B, ",")
    r1 = int((A[1] + B[1])/2) 
    r2 = int((A[2] + B[2])/2)
    return(r1 "," r2)
}
