module FA(A,B,C,S,CARRY);
input A,B,C;
output S,CARRY;
wire w1,w2,w3;
xor(w1,A,B);
xor(S,A,B);

and(w2,A,B);
and(w3,w1,C);
or(CARRY,w2,w3);


endmodule 
