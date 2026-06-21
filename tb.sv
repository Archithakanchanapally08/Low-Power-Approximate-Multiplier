`include "interface.sv"
`include "HA.v"
`include "FA.v"
`include "mux2x1.v"
`include "AC_COMP.v"
`include "APP_COM.v"
`include "EDC_COM.v"
`include "PPD.v"
`include "RECON_MUL_APPR.v"
`include "transaction.sv"
`include "environment.sv"
module tb;
intf f();
RECON_MUL_APPR dut(.A(f.a),.B(f.b),.Tr(f.truc),.OUT(f.out));
environment env;
string str;

initial
begin
$value$plusargs("testcase=%s",str);
f.a=0;f.b=0;f.truc=0;
#10000;$finish;
end
initial
begin
	env=new();
	env.run(str);
end
endmodule
