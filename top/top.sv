`include "spi_interface.sv"
`include "spi_transaction.sv"
`include "spi_genarator.sv"
`include "spi_driver.sv"

module top;
  spi_interface intf;
  slave dut(intf.slave);
  spi_genarator gen;
  spi_driver drv;
  mailbox mbxgd;
  
  initial begin
    intf.sclk=0;
    forever #5 intf.sclk=~intf.sclk;
  end
  initial begin
    intf.rst_n=0;
    #5 intf.rst_n=1;
  end
  initial begin
    $dumpfile("dump.vcd");   
    $dumpvars(0, top);      
  end
  initial begin
    #500;
    $finish;
  end
  
  initial begin
    mbxgd=new();
    gen=new(mbxgd);
    drv=new(intf,mbxgd);
    fork
      gen.run();
      drv.run();
    join_none
  end
  
endmodule
