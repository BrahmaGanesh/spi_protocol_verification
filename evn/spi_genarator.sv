class spi_genarator;
  spi_transaction tr;
  mailbox mbxgd;
  
  function new(mailbox mbxgd);
    this.mbxgd=mbxgd;
  endfunction
  
  task run();
    tr=new();
    repeat(2)begin
      tr.randomize();
      tr.display("GEN");
      mbxgd.put(tr);
      #10;
    end
  endtask
endclass