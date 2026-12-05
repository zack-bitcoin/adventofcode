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
      //printf("%i %i\n", i+(j*l), p);
      if((letter == x) || (letter == '?')){
      } else if ((i+(j*l)) >= p){
	printf("here\n");
      } else if(x =='?'){ x = letter;
      } else { return(0);}
    }
  }
  return(l);
}
int min_cycle(char string[], int p)
{
  for(int l=1; l<p; l++){
    if(valid_cycle(p, string, l)){
      printf("min cycle was %i\n", l);
      return(l);
    }
  }
}
int main()
{
  int c, steps;
  int p = 0;
  int sum = 0;
  char x, letter;
  //load the string into ram.
  c = getchar();
  while(c != EOF){
    if(c == '\n'){
      //printf("%i ", min_cycle(string, p));
      sum += min_cycle(string, p);
      p=0;
    } else {
      string[p] = c;
      p+=1;
    }
    c = getchar();
  }
  sum += min_cycle(string, p);
  printf("done %i \n", sum);
}

