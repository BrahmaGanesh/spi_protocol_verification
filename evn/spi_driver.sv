class spi_driver;
  mailbox mbxgd;
  spi_transaction tr;
  spi_interface vif;
  
  function new(virtual spi_interface vif,mailbox mbxgd);
    this.vif=vif;
    this.mbxgd=mbxgd;
  endfunction
  
  task run();
    forever begin
      mbxgd.get(tr);
      vif.cs<=0;
      repeat(8) begin
      vif.mosi <= tr.tx_data[7];
      tr.tx_data<= {tr.tx_data[6:0],1'b0};
      @(posedge vif.sclk);
    end
      vif.cs<=1;
      #5;
    end
  endtask
  endclass