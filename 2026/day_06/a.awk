function connect(a, b){
    connect2(a, b)
    connect2(b, a)
}
function connect2(a, b){
    if(Connection[a]){
        Connection[a] = Connection[a] "," b
    } else {
        Connection[a] = b
    }
}
function unconnect_all(a,      M, As, i){
    M = split(Connection[a], As, ",")
    for(i=1; i<=M; i++){
        unconnect(a, As[i])
    }
}
function unconnect(a, b){
    unconnect2(a, b)
    unconnect2(b, a)
}
function unconnect2(a, b,     s1, M, s2, i){
    s1=Connection[a]
    M = split(s1, C, ",")
    Connection[a] = ""
    for(i=1; i<=M; i++){
        if(!(C[i] == b)){
            connect2(a, C[i])
        }
    }
}
{
    split($0, A, "-")
    Elements[A[1]] = 1
    M = split(A[2], B, ",")
    for(i=1; i<=M; i++){
        Elements[B[i]] = 1
        connect(A[1], B[i])
    }
}
END{
    LIMIT = 1000
    for(j=1; j<=LIMIT; j++){
        corners = 0
        sides = 0
        middles = 0
        corners_list = ""
        sides_list = ""
        for(key in Elements){
            M = split(Connection[key], Temp, ",")
            if(M == 2){
                corners += 1
                corners_list = corners_list "," key
            } else if (M == 3){
                sides += 1
                s = Connection[key]
                sides_list = sides_list "," key
            } else if (M == 4){
                middles += 1
            }
        }
        split(substr(corners_list, 2), CL, ",")
        ManySides = split(substr(sides_list, 2), SL, ",")
        for(i=1; i<=4; i++){
            delete Elements[CL[i]]
        }
        for(i=1; i<=ManySides; i++){
            unconnect_all(SL[i])
            delete Elements[SL[i]]
        }
	if(j == 1){
	    LIMIT = int((int(1+(sides/4))-2)/2)
	}
        print("corners " corners " sides " sides " middles " middles)
    }
    print("~~~~~~~")
    for(key in Elements){
        M = split(Connection[key], Temp, ",")
        if(M == 2){
        } else if (M == 3){
            s = Connection[key]
            for(i=1; i<=M; i++){
            }
        } else if (M == 4){
            print("absolute middle: " key)
        }
    } 
}
