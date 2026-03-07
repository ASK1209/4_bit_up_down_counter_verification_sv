module tb;

    logic clk;
    logic rst;
    logic enable;
    logic up_down;
    logic [3:0] count;

    // DUT
    up_down_counter dut (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .up_down(up_down),
        .count(count)
    );

    // Clock
    always #5 clk = ~clk;

    // ----------------------------
    // Transaction Class
    // ----------------------------
    class transaction;
        rand bit enable;
        rand bit up_down;

        constraint enable_dist {
            enable dist {1 := 70, 0 := 30};
        }
    endclass

    transaction tr;

    // ----------------------------
    // Reference Model
    // ----------------------------
    logic [3:0] expected;

    // Golden model (separate always block)
    always @(posedge clk) begin
        if (rst)
            expected <= 0;
        else if (enable) begin
            if (up_down)
                expected <= expected + 1;
            else
                expected <= expected - 1;
        end
    end

    // Checker (after NBA update)
    always @(posedge clk) begin
        #1;
        if (!rst) begin
            if (count !== expected)
                $error("Mismatch! Expected=%0d Got=%0d", expected, count);
        end
    end

    // ----------------------------
    // Functional Coverage
    // ----------------------------
    covergroup counter_cg @(posedge clk);
        coverpoint enable;
        coverpoint up_down;
        coverpoint count { bins all_states[] = {[0:15]}; }
        cross enable, up_down;
    endgroup

    counter_cg cg = new();

    // ----------------------------
    // Assertions
    // ----------------------------
	property up_check;
 		@(posedge clk)
 		disable iff (rst)
 		(enable && up_down)
 		|-> ##1 (count == (($past(count) + 1) % 16));
	endproperty

	assert property (up_check);
    property down_check;
 		@(posedge clk)
 		disable iff (rst)
 		(enable && !up_down)
 		|-> ##1 (count == (($past(count) - 1) % 16));
	endproperty

	assert property (down_check);
    property hold_check;
 		@(posedge clk)
 		disable iff (rst)
 		(!enable)
 		|-> ##1 (count == $past(count));
	endproperty

	assert property (hold_check);



    /*property hold_check;
        @(posedge clk)
        disable iff (rst)
        (!enable) |-> (count == $past(count));
    endproperty
    assert property (hold_check);*/
    /*property hold_check;
    @(posedge clk)
    disable iff (rst)
    (!enable && !$isunknown($past(count))) 
    |-> (count == $past(count));
endproperty
assert property (hold_check);*/



    /*property up_check;
        @(posedge clk)
        disable iff (rst)
        (enable && up_down) |-> (count == $past(count) + 1);
    endproperty
    assert property (up_check);

    property down_check;
        @(posedge clk)
        disable iff (rst)
        (enable && !up_down) |-> (count == $past(count) - 1);
    endproperty
    assert property (down_check);*/

    // ----------------------------
    // Test Sequence
    // ----------------------------
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        tr = new();

        clk = 0;
        rst = 1;
        enable = 0;
        up_down = 1;

        #10 rst = 0;

        repeat (200) begin
            assert(tr.randomize());

            @(negedge clk);
            enable  = tr.enable;
            up_down = tr.up_down;

            @(posedge clk);
            cg.sample();
        end

        $display("Simulation Completed");
        $display("Coverage = %0.2f %%", cg.get_coverage());
        $finish;
    end

endmodule
