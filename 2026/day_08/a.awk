/Seed/ { Seed = $2 }
/start/ { Start = $3 }
/length/ { Length = $3 }
END{
    size_limit = Start + Length
    password = Seed
    i=1
    while(length(password) < size_limit){
	s = substr(password, i, i)
	password = password reverse(s)
	i++
    }
    print(substr(password, Start, Length))
}
function reverse(a,       i, r) {
    r = ""
    for(i=1; i<=length(a); i++)
	r = substr(a, i, 1) r
    return(r)
}
