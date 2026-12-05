// compile like: gcc b.c
// run like this: cat input | ./a.out


#include <stdio.h>
char string[30000];
int valid_cycle(int p, char s[], int l){
  int steps;
  char x, letter;
  steps = (p/l) + 1;
  for(int i=0; i<l; i++){
    x = '?';
    for(int j=0; j<(steps-1); j++){
      letter = string[i+(j*l)];
      if((letter == x) || (letter == '?')){
      } else if(x =='?'){ x = letter;
      } else { return(0);}
    }
  }
  return(l);
}
int main()
{
  int c, steps;
  int p = 0;
  char x, letter;
  //load the string into ram.
  c = getchar();
  while(c != EOF){
    if(!(c == '\n')){
      string[p] = c;
      p+=1;
    }
    c = getchar();
  }
  for(int l=1; l<p; l++){
    if(valid_cycle(p, string, l)){
      printf("done %i \n", l);
      return(0);
    }
  }
}
