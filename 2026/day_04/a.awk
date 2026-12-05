{
    r = min_cycle($0)
    sum += r
}
END {print(sum)}

function min_cycle(s,     len, i){
    len = length(s)
    for(i=1; i<=len; i++)
        if(valid_cycle($0, i))
            return(i)
}
function valid_cycle(s, l){
    steps = int(length(s)/l)+1
    for(i=1; i<=l; i++){
        x = "?"
        for(j=0; j<steps; j++){
            letter = substr(s, i+(j*l), 1)
            if(letter == "?"){
            } else if(!letter){
            } else if(letter == x){
            } else if(x == "?"){
                x = letter
            } else {
                return(0)
            }
        }
    }
    #print("cycle length success " l)
    return(l)
}
