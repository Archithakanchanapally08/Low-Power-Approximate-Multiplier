module APP_COM(A,B,C,D,SUM,CARRY);
input A,B,C,D;
output SUM,CARRY;
wire W1,W2,W3,W4,W5,W6,W7;


and(w1,A,B);
or(w2,A,B);
and(w3,C,D);
or(w4,C,D);

or(w5,w1,w3);
and(w6,w2,w4);

xor(SUM,w5,w2,w4);
or(CARRY,w5,w6);

endmodule
