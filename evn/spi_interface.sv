interface spi_interface;
  logic sclk;
  logic rst_n;
  logic cs;
  logic mosi;
  logic miso;
  
  clocking m_cb @(posedge sclk);
    default input #1 output #2;
    input miso;
    output sclk,cs,mosi;
  endclocking
   clocking s_cb @(posedge sclk);
    default input #1 output #2;
    output miso;
    input sclk,cs,mosi,rst_n;
  endclocking
  
  modport slave(s_cb);
    modport master(m_cb);
endinterface