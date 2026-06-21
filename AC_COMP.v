module AC_COM(A,B,C,D,CIN,SUM,CARRY,COUT);

input A,B,C,D,CIN;
output SUM,CARRY,COUT;

wire S1;

FA F1(A,B,C,S1,COUT);
FA F2(S1,D,CIN,SUM,CARRY);

endmodule 
