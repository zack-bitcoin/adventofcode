@include "graph.awk"
function top_right(TL, sides_list,      B){
    split(Connection[TL], B, ",")
    return(walk_edge(B[1], TL, sides_list, corners_list))
}
function walk_edge(node, behind, edge, corners,     B, M, i){
    #behind starts as a corner, and node is one of the peers
    #of that corner. We walk towards another corner, making
    #a list of the nodes on this edge into the global variable EDGE.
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
    print("top left corner is " CL[1])
    EDGE = ""
    TR = top_right(CL[1], sides_list) #sets EDGE to store the
    #list of nodes on the top row of the square.
    EDGE = CL[1] EDGE 
    print("top right corner is " TR)

    #next calculate the absolute position of every node in the square,
    #by going row by row, starting at the top edge we have already found.
    index_from(EDGE, 1)

    print(Pos[1] " -> 47,30")
    print(Pos[2] " -> 29,59")
    print(Pos[3] " -> 56,35")
    print(Pos[2026] " -> ???")
    split(Pos[1], A1, ",")
    split(Pos[2], A2, ",")
    split(Pos[3], A3, ",")
    split(Pos[2026], A4, ",")
    #linear interpolation to find the result.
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
    print("result: " R1 "," R2)
}
function index_from(edge, row_number,      M, E, i){
    #storing absolute position of every node in the square.
    if(!edge){return(0)}
    M = split(edge, E, ",")
    for(i=1; i<=M; i++)
	Pos[E[i]] = row_number "," i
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
