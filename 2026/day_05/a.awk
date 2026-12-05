@include "button.awk"
{
    ManyButtons = split($0, Buttons, " ")
}
END{
    tree(0, 3)
    for(key in Results){ sum += key }
    print(sum)
}
function tree(n, many,     n2, i){
    if(many == 0){ return(0) }
    for(i=1; i<=ManyButtons; i++){
	n2 = button(Buttons[i], n)
	Results[n2] = 1
	tree(n2, many-1)
    }
}
