class monitor;
transaction tx;
virtual intf vif;
mailbox #(transaction) mtsb;
bit[7:0]  temp_m, temp_n;
bit[15:0] temp_p;
bit[3:0]  temp_truc;

function new(mailbox #(transaction) mtsb);
this.mtsb=mtsb;
vif=tb.f;
endfunction

task run();
forever
begin

if((vif.a!=temp_m | vif.b!=temp_n) | (vif.truc!=temp_truc) | (vif.out!=temp_p)) begin
tx=new();
temp_m=vif.a;
tx.a=vif.a;
temp_n=vif.b;
tx.b=vif.b;
temp_truc=vif.truc;
tx.truc=vif.truc;
#1;
temp_p=vif.out;
tx.out=vif.out;
mtsb.put(tx);
tx.display("mon");
end
#1;
end
endtask
endclass
