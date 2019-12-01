module IO_Shifter(Control_Inputs, DIP_Inputs, clk, reset, outControls, outDIPs, outCtrl, Outputs);

input[31:0] Control_Inputs;
input[23:0] DIP_Inputs;
output reg outControls;
output reg outDIPs;
input reset;
input clk;

reg[31:0] Control_shifter;
reg[23:0] DIP_shifter;

reg[3:0] OutputCounter;
output reg[7:0] Outputs;
input outCtrl;

always @(negedge clk)
begin
	
	if(reset == 'b0)
	begin
		DIP_shifter[23:0] <= DIP_Inputs;
		Control_shifter[31:0] <= Control_Inputs[31:0];
		outControls <= Control_Inputs[0];
		outDIPs <= DIP_Inputs[0];
		
		OutputCounter <= 'b0001;
		Outputs[0] <= outCtrl;		
	end
	
	if(reset == 'b1)
	begin
		Control_shifter[30:0] <= Control_shifter[31:1];
		Control_shifter[31] <= 'b0;
		outControls <= Control_shifter[1];
		
		DIP_shifter[22:0] <= DIP_shifter[23:1];
		DIP_shifter[23] <= 'b0;
		outDIPs <= DIP_shifter[1];
		
		if(OutputCounter[3] == 'b0)
		begin
			OutputCounter <= OutputCounter + 'd1;
			Outputs[OutputCounter] <= outCtrl;
		end
		
	end
end

endmodule
