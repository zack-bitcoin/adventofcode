/Seed/ { Seed = $2 }
/start/ { Start = $3 }
/length/ { Length = $3 }
function tri(n){return(int(n*(n+1)/2))}
function itri(t){return(int((sqrt(1+(8*t))-1)/2))}
function doit(n,        n2, n3, n4) {
    if(n <= (length(Seed))){return(substr(Seed,n,1))}
    n2 = n - length(Seed)
    n3 = itri(n2-1)
    n4 = tri(n3)-n2+(2*(n3+1))
    return(doit(n4))
}
END{
    Boost = 100000000000000
    for(i=0; i<Length; i++){
	part2 = part2 doit(Start+Boost+i)
	part1 = part1 doit(Start+i)
    }
    print("part1: " part1 " part2: "part2)
}
