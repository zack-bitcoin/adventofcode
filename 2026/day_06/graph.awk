function connect(a, b){
    connect2(a, b)
    connect2(b, a)
}
function connect2(a, b){
    if(Connection[a])
        Connection[a] = Connection[a] "," b
    else 
        Connection[a] = b
}
function unconnect_all(a,      M, As, i){
    M = split(Connection[a], As, ",")
    for(i=1; i<=M; i++)
        unconnect(a, As[i])
}
function unconnect(a, b){
    unconnect2(a, b)
    unconnect2(b, a)
}
function unconnect2(a, b,     s1, M, s2, i){
    s1=Connection[a]
    M = split(s1, C, ",")
    Connection[a] = ""
    for(i=1; i<=M; i++)
        if(!(C[i] == b))
            connect2(a, C[i])
}
