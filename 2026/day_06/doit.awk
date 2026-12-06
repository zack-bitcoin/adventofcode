#helper functions to keep track of the connections between lights.
function connect(a, b){
    #make a bidirectional connection between a and b.
    connect2(a, b)
    connect2(b, a)
}
function connect2(a, b){
    #make a one direction connection between a and b.
    if(Connection[a])
        Connection[a] = Connection[a] "," b
    else 
        Connection[a] = b
}
function unconnect_all(a,      M, As, i){
    #disconnect `a` from all of its peers.
    M = split(Connection[a], As, ",")
    for(i=1; i<=M; i++)
        unconnect(a, As[i])
}
function unconnect(a, b){
    #break connection in both directions between a and b.
    unconnect2(a, b)
    unconnect2(b, a)
}
function unconnect2(a, b,     s1, M, s2, i){
    #break connection in one direction between a and b.
    s1=Connection[a]
    M = split(s1, C, ",")
    Connection[a] = ""
    for(i=1; i<=M; i++)
        if(!(C[i] == b))
            connect2(a, C[i])
}

function top_right(TL, sides_list,      B){
#given the top left corner, and a list of which nodes are sides
#and corners. store the top row into EDGE.
    split(Connection[TL], B, ",")
    return(walk_edge(B[1], TL, sides_list, corners_list))
}
function walk_edge(node, behind, edge, corners,     B, M, i){
    #behind starts as a corner, and node is one of the peers
    #of that corner. We walk towards another corner, making
    #a list of the nodes on this edge
    EDGE = EDGE "," node
    M = split(Connection[node], B, ",")
    for(i=1; i<=M; i++){
        if(!(B[i] == behind)){
            if(is_in(B[i], edge)){
                return(walk_edge(B[i], node, edge, corners))
            } else if (is_in(B[i], corners)){
                EDGE = EDGE "," B[i]
                return(B[i])
            }
        }
    }
    print("walk edge error")
}
function is_in(a, l,      M, L){
    #check whether string 'a' is in the comma seperated list l.
    M = split(l, L, ",")
    for(i=1; i<=M; i++)
        if(a == L[i])
            return(1)
    return(0)
}
#loading the input into RAM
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
    corners_list = ""
    sides_list = ""
    #identify corners and edges because they have 2 or 3 peers instead of 4.
    for(key in Elements){
        M = split(Connection[key], Temp, ",")
        if(M == 2){
            corners_list = corners_list "," key
        } else if (M == 3){
            sides_list = sides_list "," key
        }
    }
    split(substr(corners_list, 2), CL, ",")
    EDGE = ""
    TR = top_right(CL[1], sides_list) 
    EDGE = CL[1] EDGE 
    #EDGE is a list of nodes on the top row of the square.

    #calculate the absolute position of every node in the square,
    #by going row by row, starting at the top edge we have already found.
    index_from(EDGE, 1)

    #linear interpolation to find the result.
    split(Pos[1], A1, ",")
    split(Pos[2], A2, ",")
    split(Pos[3], A3, ",")
    split(Pos[2026], A4, ",")
    if((A1[1] - 47) == (A2[1] - 29)){
	R1 = A4[1] - (A1[1] - 47)
    } else if ((A1[1] + 47) == (A2[1] + 29)){
	R1 = (A1[1] + 47) - A4[1]
    } else {
	print("can't find R1")
    }
    if((A1[2] - 30) == (A2[2] - 59)){
	R2 = A4[2] - (A1[2] -30)
    } else if ((A1[2] + 30) == (A2[2] + 59)){
	R2 = (A1[2] + 30) - A4[2]
    } else {
	print("can't find R2")
    }
    print("Part 2: " R1 "," R2)
}
function index_from(edge, row_number,      M, E, i){
    if(!edge){return(0)}
    M = split(edge, E, ",")
    for(i=1; i<=M; i++){
	Pos[E[i]] = row_number "," i
	if((i==21)&&(row_number==21)){
	    print("Part 1: " E[i])
	}
    }
    edge2 = next_edge(edge)
    return(index_from(edge2, row_number+1))
}
function next_edge(edge,        M, E, i, j, N, Cs, edge2, Es) {
    #given the top row, find the 2nd row, and then disconnect the top row.
    M = split(edge, E, ",")
    for(i=1; i<=M; i++)
        Es[E[i]] = 1
    edge2 = ""
    for(i=1; i<=M; i++){
        N = split(Connection[E[i]], Cs, ",")
        for(j=1; j<=N; j++)
            if(!(Es[Cs[j]]))
                edge2 = edge2 "," Cs[j]
    }
    for(i=1; i<=M; i++)
        unconnect_all(E[i])
    return(substr(edge2, 2))
}
