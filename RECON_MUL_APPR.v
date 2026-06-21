module RECON_MUL_APPR(A,B,Tr,OUT);

input [7:0]A,B;
input [3:0]Tr;
output [15:0]OUT;

wire [9:0]t,c1;
wire [25:0]c;
wire [21:0]s;
wire [15:0]s1;
wire [2:0]err;
wire [5:0]p;
wire [18:1]g,r;
wire [7:0]carry;
wire [12:0]o;
wire [12:2]d;

PPD p1(Tr[0],A[0],B[0],t[0]);
PPD p2(Tr[0],A[0],B[1],t[1]);
PPD p3(Tr[0],A[0],B[2],t[2]);
PPD p4(Tr[0],A[0],B[3],t[3]);
PPD p5(Tr[1],A[0],B[4],c[0]);
PPD p6(Tr[1],A[0],B[5],c[1]);
PPD p7(Tr[1],A[0],B[6],c[2]);
PPD p8(Tr[1],A[0],B[7],c[3]);

PPD p9(Tr[0],A[1],B[0],t[4]);
PPD p10(Tr[0],A[1],B[1],t[5]);
PPD p11(Tr[0],A[1],B[2],t[6]);
PPD p12(Tr[1],A[1],B[3],c[4]);
PPD p13(Tr[1],A[1],B[4],c[5]);
PPD p14(Tr[1],A[1],B[5],c[6]);
PPD p15(Tr[1],A[1],B[6],c[7]);
PPD p16(Tr[2],A[1],B[7],s[0]);

PPD p17(Tr[0],A[2],B[0],t[7]);
PPD p18(Tr[0],A[2],B[1],t[8]);
PPD p19(Tr[1],A[2],B[2],c[8]);
PPD p20(Tr[1],A[2],B[3],c[9]);
PPD p21(Tr[1],A[2],B[4],c[10]);
PPD p22(Tr[1],A[2],B[5],c[11]);
PPD p23(Tr[2],A[2],B[6],s[1]);
PPD p24(Tr[2],A[2],B[7],s[2]);

PPD p25(Tr[0],A[3],B[0],t[9]);
PPD p26(Tr[1],A[3],B[1],c[12]);
PPD p27(Tr[1],A[3],B[2],c[13]);
PPD p28(Tr[1],A[3],B[3],c[14]);
PPD p29(Tr[1],A[3],B[4],c[15]);
PPD p30(Tr[2],A[3],B[5],s[3]);
PPD p31(Tr[2],A[3],B[6],s[4]);
PPD p32(Tr[2],A[3],B[7],s[5]);

PPD p33(Tr[1],A[4],B[0],c[16]);
PPD p34(Tr[1],A[4],B[1],c[17]);
PPD p35(Tr[1],A[4],B[2],c[18]);
PPD p36(Tr[1],A[4],B[3],c[19]);
PPD p37(Tr[2],A[4],B[4],s[6]);
PPD p38(Tr[2],A[4],B[5],s[7]);
PPD p39(Tr[2],A[4],B[6],s[8]);
PPD p40(Tr[2],A[4],B[7],s[9]);

PPD p41(Tr[1],A[5],B[0],c[20]);
PPD p42(Tr[1],A[5],B[1],c[21]);
PPD p43(Tr[1],A[5],B[2],c[22]);
PPD p44(Tr[2],A[5],B[3],s[10]);
PPD p45(Tr[2],A[5],B[4],s[11]);
PPD p46(Tr[2],A[5],B[5],s[12]);
PPD p47(Tr[2],A[5],B[6],s[13]);
PPD p48(Tr[3],A[5],B[7],p[0]);

PPD p49(Tr[1],A[6],B[0],c[23]);
PPD p50(Tr[1],A[6],B[1],c[24]);
PPD p51(Tr[2],A[6],B[2],s[14]);
PPD p52(Tr[2],A[6],B[3],s[15]);
PPD p53(Tr[2],A[6],B[4],s[16]);
PPD p54(Tr[2],A[6],B[5],s[17]);
PPD p55(Tr[3],A[6],B[6],p[1]);
PPD p56(Tr[3],A[6],B[7],p[2]);

PPD p57(Tr[1],A[7],B[0],c[25]);
PPD p58(Tr[2],A[7],B[1],s[18]);
PPD p59(Tr[2],A[7],B[2],s[19]);
PPD p60(Tr[2],A[7],B[3],s[20]);
PPD p61(Tr[2],A[7],B[4],s[21]);
PPD p62(Tr[3],A[7],B[5],p[3]);
PPD p63(Tr[3],A[7],B[6],p[4]);
PPD p64(Tr[3],A[7],B[7],p[5]);

HA h1(t[1],t[4],g[1],r[1]);
FA f1(t[2],t[5],t[7],g[2],r[2]);
APP_COM c11(t[3],t[6],t[8],t[9],g[3],r[3]);
APP_COM c21(c[0],c[4],c[8],c[12],g[4],r[4]);
APP_COM c31(c[1],c[5],c[9],c[13],g[5],r[5]);
HA h2(c[17],c[20],g[6],r[6]);
APP_COM c41(c[2],c[6],c[10],c[14],g[7],r[7]);
FA f2(c[18],c[21],c[23],g[8],r[8]);
EDC_COM c51(c[3],c[7],c[11],c[15],g[9],r[9],err[0]);
EDC_COM c61(c[19],c[22],c[24],c[25],g[10],r[10],err[1]);
//and(err[2],err[0],err[1]);
mux2x1 m0(err[0],err[1],err[1],err[2]);
FA f3(s[0],s[1],s[3],g[11],r[11]);
AC_COM c71(s[6],s[10],s[14],s[18],1'b0,g[12],r[12],carry[0]);
HA h3(s[2],s[4],g[13],r[13]);
AC_COM c81(s[7],s[11],s[15],s[19],carry[0],g[14],r[14],carry[1]);
AC_COM c91(s[8],s[12],s[16],s[20],carry[1],g[15],r[15],carry[2]);
AC_COM c10(s[9],s[13],s[17],s[21],carry[2],g[16],r[16],carry[3]);
AC_COM c112(1'b0,p[0],p[1],p[3],carry[3],g[17],r[17],carry[4]);
FA f4(p[2],p[4],carry[4],g[18],r[18]);

//xor(o[0],g[2],r[1]);
//xor(o[1],g[3],r[2]);

mux2x1 m1(~g[2],g[2],r[1],o[0]);
mux2x1 m2(~g[3],g[3],r[2],o[1]);
FA f5(g[4],r[3],c[16],o[2],d[2]);
FA f6(g[5],r[4],g[6],o[3],d[3]);
APP_COM c12(g[7],r[5],g[8],r[6],o[4],d[4]);
APP_COM c13(g[9],r[7],g[10],r[8],o[5],d[5]);
AC_COM c14(g[11],r[9],g[12],r[10],err[2],o[6],d[6],carry[5]);
AC_COM c15(g[13],r[11],g[14],r[12],carry[5],o[7],d[7],carry[6]);
AC_COM c16(g[15],r[13],r[14],s[5],carry[6],o[8],d[8],carry[7]);
FA f7(g[16],r[15],carry[7],o[9],d[9]);
FA f8(g[17],r[16],d[9],o[10],d[10]);
FA f9(g[18],r[17],d[10],o[11],d[11]);
FA f10(r[18],p[5],d[11],o[12],d[12]);

HA h4(o[3],d[2],s1[5],c1[0]);
FA f11(o[4],d[3],c[0],s1[6],c1[1]);
FA f12(o[5],d[4],c[1],s1[7],c1[2]);
FA f13(o[6],d[5],c[2],s1[8],c1[3]);
FA f14(o[7],d[6],c[3],s1[9],c1[4]);
FA f15(o[8],d[7],c[4],s1[10],c1[5]);
FA f16(o[9],d[8],c[5],s1[11],c1[6]);
HA h5(o[10],c[6],s1[12],c1[7]);
HA h6(o[11],c[7],s1[13],c1[8]);
HA h7(o[12],c[8],s1[14],c1[9]);
mux2x1 m4(~d[12],d[12],1'b0,s1[15]);

assign s1[0]=t[0];
assign s1[1]=g[1];
assign s1[2]=o[0];
assign s1[3]=o[1];
assign s1[4]=o[2];

assign OUT = s1;


endmodule 



