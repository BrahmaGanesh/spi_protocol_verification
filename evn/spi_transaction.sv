class spi_transaction;
  bit sclk;
  bit cs;
  rand bit [7:0] tx_data;
  bit [7:0] rx_dat;
  
  function void display(string id);
     $display("SPI transaction %s: TX=%0h RX=%0h", id, tx_data, rx_data);
  endfunction
endclass