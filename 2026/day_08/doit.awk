function doit(n) {
    if(n <= (length(Seed))){return(substr(Seed, n, 1))}
    if(n in DOIT){ return(DOIT[n]) }#memoization not helpful because we only look up 87 letters of the string.
    n2 = n - length(Seed)
    n3 = tri(itri(n2-1)) - n2 + (2 * (itri(n2-1)+1))
    r = doit(n3)
    DOIT[n] = r
    return(r)
}
/Seed/ { Seed = $2 }
/start/ { Start = $3 }
/length/ { Length = $3 }
function tri(n){return(int(n*(n+1)/2))}
function itri(t){
    #t = n*(n+1) / 2
    #2*t = n*n + n
    #n*n + n - 2t = 0
    #n = (-1 +- sqrt(1 + 8t) ) /2. we want only positives
    return(int((sqrt(1+(8*t)) - 1)/2))
}
END{
    Boost = 100000000000000
    for(i=0; i<Length; i++){
	result = result doit(Start+Boost+i)
	part1 = part1 doit(Start+i)
    }
    print("part1: " part1)
    print("part2: " result)
    for(key in DOIT){
	sum += 1
    }
    print("calculated this many letters of the string: " sum)
}

