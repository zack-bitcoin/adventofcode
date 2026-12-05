@include "button.awk"
{
    ManyButtons = split($0, Buttons, " ")
}
END{
    tree(0)
    for(key in Results){sum += key}
    print(sum)
}
function tree(n,     n2, i){
    for(i=1; i<=ManyButtons; i++){
	n2 = button(Buttons[i], n)
	if(n2 > 9999){n2 = n}
	if(!(Results[n2] == 1)){
	    Results[n2] = 1
	    tree(n2)
	}
    }
}
