module mux2x1(A,B,S,OUT);

input A,B,S;
output reg OUT;

/*
nmos(OUT,B,S);
pmos(OUT,B,~S);
nmos(OUT,A,~S);
pmos(OUT,A,S);
*/
always@(*) begin
if(S==1)
OUT=B;
else 
OUT=A;
end
endmodule
