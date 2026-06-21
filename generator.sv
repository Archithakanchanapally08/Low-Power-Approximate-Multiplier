//`include "transaction.sv"
class generator;
	transaction t;
	mailbox #(transaction)gdmb,gtsb;
	int i=1;
//string str;
	function new(mailbox #(transaction)gdmb,gtsb);
	this.gdmb=gdmb;
	this.gtsb=gtsb;
	endfunction


	task run(string str);
//	str="inc_testcase";
	case(str)
	"rand_testcase" :begin
	                 repeat(200)
	    				begin
						t=new();
						//assert (t.randomize() with{t.a==7;t.b==0;});
						assert (t.randomize() with {t.truc==4'b0011;});
						gdmb.put(t);
						gtsb.put(t);
						//	t.display("generator");
						end
						end
	"inc_testcase" :begin
					repeat(254)
					begin
					t=new();
					assert (t.randomize() with{t.a==i;t.b==i;t.truc==4'b1100;});
					gdmb.put(t);
					gtsb.put(t);
					i=i+1;
					end
					end
	"brev_testcase" :begin
	 					repeat(254)
						begin 
						t=new();
						assert (t.randomize() with{t.a==i;t.b==256-i;t.truc==4'b0011;});
						gdmb.put(t);
						gtsb.put(t);
						i=i+1;
						end
						end
	"evenodd_testcase" :begin
	                    i=0;
	 					repeat(254)
						begin
						t=new();
						if(i%2==0)
						assert (t.randomize() with{t.a==i;t.b==i+1;t.truc==4'b0110;});
						else
						assert (t.randomize() with{t.a==i+1;t.b==i;t.truc==4'b1001;});
						gdmb.put(t);
						gtsb.put(t);
						i=i+1;
				
						end
						end

					endcase
	endtask
	
endclass
