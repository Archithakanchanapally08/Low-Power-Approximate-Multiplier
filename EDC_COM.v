module EDC_COM(A,B,C,D,SUM,CARRY,ERR);
input A,B,C,D;
output SUM,CARRY,ERR;

wire w1,w2,w3,w4,w5,w6,w7;



and(w1,A,B);
or(w2,A,B);
and(w3,C,D);
or(w4,C,D);

or(w5,w1,w3);
and(w6,w2,w4);

xor(SUM,w5,w2,w4);
or(CARRY,w5,w6);
and(ERR,w1,w3);

endmodule 
