//`include "transaction.sv"
class driver;
	transaction t;
		mailbox #(transaction)gdmb;
virtual intf vif;
	function new(mailbox #(transaction)gdmb);
	this.gdmb=gdmb;
	vif=tb.f;
	endfunction
	
	task run();
		forever
		begin
			gdmb.get(t);
			t =new t;
			vif.a=t.a;
			vif.b=t.b;
			vif.truc=t.truc;
            #2;
			t.out=vif.out;
			#10;
		//	t.display("driver");
		end
	endtask



	

endclass
