module IO_Shifter(Control_Inputs, DIP_Inputs, clk, reset, outControls, outDIPs, outCtrl, Outputs);

input[31:0] Control_Inputs;
input[31:0] DIP_Inputs;
output reg outControls;
output reg outDIPs;
input reset;
input clk;

reg[4:0] Counter;

output reg[9:0] Outputs;
input outCtrl;

always @(negedge clk)
begin
	
	if(reset == 'b0)
	begin
		outControls <= Control_Inputs[0];
		outDIPs <= DIP_Inputs[0];
		Outputs[0] <= outCtrl;
		Counter <= 'b00001;
	end
	
	if(reset == 'b1)
	begin
		outControls <= Control_Inputs[Counter];
		outDIPs <= DIP_Inputs[Counter];
		
		if(Counter < 'd10)
		begin
			Outputs[Counter] <= outCtrl;
		end
		
		Counter <= Counter + 'b1;
		
	end
end

endmodule
