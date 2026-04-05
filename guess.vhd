architecture rtl of circuit1 is
begin
    process(x, y, z)
    begin
        if x = '0' then
            o <= y;
        else
            o <= z;
        end if;
    end process;
end rtl;

architecture rtl of circuit2 is
begin
    o <= y when x = '0' else z;
end rtl;

architecture rtl of circuit3 is
begin
    process(a)
    begin
        case a is
            when "00" => y <= "0001";
            when "01" => y <= "0010";
            when "10" => y <= "0100";
            when "11" => y <= "1000";
            when others => y <= "0000";
        end case;
    end process;
end rtl;

architecture rtl of circuit4 is
begin
    process(a)
    begin
        case a is
            when "0001" => y <= "00";
            when "0010" => y <= "01";
            when "0100" => y <= "10";
            when "1000" => y <= "11";
            when others => y <= "00";
        end case;
    end process;
end rtl;

architecture rtl of circuit5 is
begin
    y <= "0001" when a = "00" else
         "0010" when a = "01" else
         "0100" when a = "10" else
         "1000";
end rtl;

architecture rtl of circuit6 is
begin
    y <= "00" when d = "0001" else
         "01" when d = "0010" else
         "10" when d = "0100" else
         "11" when d = "1000" else
         "00";
end rtl;

architecture rtl of circuit7 is
begin
    process(clk, rst)
    begin
        if rst = '1' then
            y <= (others => '0');
        elsif rising_edge(clk) then
            y <= y + 1;
        end if;
    end process;
end rtl;

architecture rtl of circuit8 is
begin
    eq <= '1' when a = b else '0';
    gt <= '1' when a > b else '0';
    lt <= '1' when a < b else '0';
end rtl;

architecture rtl of circuit9 is
begin
    process(clk, rst)
    begin
        if rst = '1' then
            q <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                q <= d;
            end if;
        end if;
    end process;
end rtl;


architecture rtl of circuit10 is
begin
    process(a, b)
    begin
        if a = b then
            eq <= '1';
        else
            eq <= '0';
        end if;

        if a > b then
            gt <= '1';
        else
            gt <= '0';
        end if;

        if a < b then
            lt <= '1';
        else
            lt <= '0';
        end if;
    end process;
end rtl;
