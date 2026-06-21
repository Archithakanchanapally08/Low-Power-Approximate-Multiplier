module PPD(Tr,A,B,OUT);

input Tr,A,B;
output OUT;
wire W;
mux2x1 m1(~Tr,B,B,W);
mux2x1 m2(W,A,A,OUT);
endmodule
