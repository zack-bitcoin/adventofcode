#keep shaving the sides off, until only the middle remains.

@include "graph.awk"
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
    LIMIT = 1000#limit is lowered once we know how big the side of the square is.
    for(j=1; j<=LIMIT; j++){#shave another layer off with each iteration.
        corners = 0
        sides = 0
        middles = 0
        corners_list = ""
        sides_list = ""
	#identifying the sides and corners to be removed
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
	    #remove the 4 corners
            delete Elements[CL[i]]
        }
        for(i=1; i<=ManySides; i++){
	    #remove the sides, and disconnect them from the middle part.
            unconnect_all(SL[i])
            delete Elements[SL[i]]
        }
	if(j == 1){
	    #now we know how big the square is, so we know how many layers to remove.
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
