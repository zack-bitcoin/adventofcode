{ s = s $0 }
END { print(min_cycle(s)) }
function min_cycle(s,     len, i){
    for(i=1; i<=length(s); i++)
        if(valid_cycle(s, i))
            return(i)
}
function valid_cycle(s, l,      steps, i, x, j, letter){
    steps = int(length(s)/l)+1
    for(i=1; i<=l; i++){
        x = "?"
        for(j=0; j<(steps-1); j++){
            letter = substr(s, i+(j*l), 1)
            if((letter == x) || (letter == "?")){
            } else if(x == "?"){ x = letter
            } else { return(0) }
        }
    }
    return(l)
}
