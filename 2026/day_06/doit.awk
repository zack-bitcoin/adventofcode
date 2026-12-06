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
function unconnect2(a, b,     s1, M, s2, i, AB){
    #break connection in one direction between a and b.
    s1=Connection[a]
    M = split(s1, C, ",")
    Connection[a] = ""
    for(i=1; i<=M; i++)
        if(!(C[i] == b))
            connect2(a, C[i])
}
function make_top_row(TL, sides, corners,      B1, Es, Cs){
#given the top left corner, and a list of which nodes are sides
#and corners. store the top row into EDGE
    match(Connection[TL], /[0-9]+/)
    B1 = substr(Connection[TL], RSTART, RLENGTH)
    list2set(sides, Es)
    list2set(corners, Cs)
    return(TL walk_edge(B1, TL, Es, Cs))
}
function list2set(l, Es,      E, M, i){
    M = split(l, E, ",")
    for(i=1; i<=M; i++){
	Es[E[i]] = 1
    }
    return(M)
}
function walk_edge(node, behind, Es, Cs,     B, M, i, E){
    #behind starts as a corner, and node is one of the peers
    #of that corner. We walk towards another corner, making
    #a list of the nodes on this edge
    EDGE = EDGE "," node
    M = split(Connection[node], B, ",")
    for(i=1; i<=M; i++){
        if(!(B[i] == behind)){
            if(Es[B[i]]){
                return(walk_edge(B[i], node, Es, Cs))
            } else if(Cs[B[i]]){
                EDGE = EDGE "," B[i]
                return(EDGE)
            }
        }
    }
    print("walk edge error")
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
    match(corners_list, /[0-9]+/)
    top_left_corner = substr(corners_list, RSTART, RLENGTH)
    top_row = make_top_row(top_left_corner,
			   sides_list, corners_list)

    #calculate the absolute position of every node in the square,
    #going row by row.
    index_from(top_row, 1)

    split(Pos[1], A1, ",")
    split(Pos[2], A2, ",")
    split(Pos[2026], A4, ",")
    R1 = interpolate(A1[1], A2[1], A4[1], 47, 29)
    R2 = interpolate(A1[2], A2[2], A4[2], 30, 59)
    print("Part 2: " R1 "," R2)
}
function interpolate(a1, a2, a4, n1, n2){
    if((a1 - n1) == (a2 - n2)){
	return(a4 - (a1 - n1))
    } else if ((a1 + n1) == (a2 + n2)){
	return((a1 + n1) - a4)
    } else {
	print("interpolate failure")
    }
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
    return(index_from(next_edge(edge), row_number+1))
}
function next_edge(edge,        M, E, i, j, N, Cs, edge2, Es) {
    #given the top row, find the 2nd row, and then disconnect the top row.
    M = list2set(edge, Es, E)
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
