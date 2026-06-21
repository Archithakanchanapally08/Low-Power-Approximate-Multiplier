`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"
class environment;
	generator gen;
	driver drv;
	monitor mon;
	scoreboard sbd;
	mailbox #(transaction)gdmb;
	mailbox #(transaction)mtsb;
	mailbox #(transaction)gtsb;

	function new();
		gdmb=new(2);
		mtsb=new(2);
		gtsb=new(2);
		gen=new(gdmb,gtsb);
		drv=new(gdmb);
		mon=new(mtsb);
		sbd=new(mtsb,gtsb);
	endfunction
	
	task run(string str);
		fork
		gen.run(str);
		drv.run();
		mon.run();
		sbd.run();
	join
	endtask
endclass
