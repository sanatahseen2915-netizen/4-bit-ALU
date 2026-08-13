module alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] ALU_Sel,
    output reg [3:0] ALU_Out,
    output reg       Carry
);

always @(*) begin
    Carry = 1'b0;

    case (ALU_Sel)
        3'b000: {Carry, ALU_Out} = A + B;       // Addition
        3'b001: {Carry, ALU_Out} = A - B;       // Subtraction
        3'b010: ALU_Out = A & B;                // AND
        3'b011: ALU_Out = A | B;                // OR
        3'b100: ALU_Out = A ^ B;                // XOR
        3'b101: ALU_Out = ~A;                   // NOT A
        3'b110: ALU_Out = A << 1;               // Shift Left
        3'b111: ALU_Out = A >> 1;               // Shift Right
        default: ALU_Out = 4'b0000;
    endcase
end

endmodule 