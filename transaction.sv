class transaction;
	rand bit[7:0]a;
	rand bit[7:0]b;
	rand bit[3:0]truc;
	bit[15:0]out;
	function void display(input string class_name);
		$display("%s  a=%d, b=%d, truc=%d, out=%d", class_name, a, b, truc, out);
	endfunction
/*	constraint abcd{

soft a inside {[0:7]};
soft b inside {[0:7]};			} */
	endclass 
