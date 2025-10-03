module slave(spi_interface intf);
  bit start;
  bit dones;
  bit [2:0] bit_cnt;
  bit [7:0] shift_in;
  bit [7:0] shift_out;

  typedef enum bit [1:0] {IDLE, LOAD, TRANSFER, DONE} state_n;
  state_n state, next_state;

  always_ff @(posedge intf.sclk or negedge intf.rst_n) begin
    if (!intf.rst_n) begin
      state     <= IDLE;
      bit_cnt   <= 0;
      start     <= 0;
      dones     <= 0;
      shift_in  <= 0;
      shift_out <= 8'hA5; 
    end else begin
      state <= next_state;
    end
  end

  always_comb begin
    next_state = state;
    case(state)
      IDLE: begin
        if (!intf.cs) next_state = LOAD;
      end

      LOAD: begin
        start      = 1;
        bit_cnt    = 0;
        next_state = TRANSFER;
      end

      TRANSFER: begin
        if (bit_cnt == 3'd7) next_state = DONE;
      end

      DONE: begin
        dones      = 1;
        next_state = IDLE;
      end
    endcase
  end

  always_ff @(posedge intf.sclk or negedge intf.rst_n) begin
    if (!intf.rst_n) begin
      bit_cnt   <= 0;
      shift_in  <= 0;
      shift_out <= 8'hA5;
    end else if (state == TRANSFER) begin
      shift_in  <= {shift_in[6:0], intf.mosi};   
      intf.miso <= shift_out[7];                 
      shift_out <= {shift_out[6:0], 1'b0};       
      bit_cnt   <= bit_cnt + 1;
    end
  end
endmodule
