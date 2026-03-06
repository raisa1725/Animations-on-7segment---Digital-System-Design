-- proiect risi modificat
-- 10,00,11,01

library work, std;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

use std.standard.all;

entity segment is
	port(
	SWITCH: in std_logic_vector(1 downto 0);
	CLK: in bit;
	AN: inout std_logic_vector (3 downto 0):="1110";
	CAT: out std_logic_vector (6 downto 0));
end segment;

architecture comportament of segment is
signal counter1: std_logic_vector(25 downto 0):="00000000000000000000000000";
signal counter2: std_logic_vector(15 downto 0):="0000000000000000";
type memo is array (4 downto 0) of std_logic_vector (6 downto 0);
type mem1 is array (15 downto 0) of std_logic_vector (6 downto 0);
type mem2 is array (7 downto 0) of std_logic_vector (6 downto 0);
constant l: memo:=(			  
0 => "1111111",   -- spatiu
1 => "0010010",   -- 5=0010010
2 => "1111001",   -- 1=1111001
3 => "0100100",   -- 2=0100100
4 => "1111000");  -- 7=1111000	

constant word: mem1:=(
0 =>l(2),	--1
1 =>l(4),	--7
2 =>l(3),	--2
3 =>l(1),	--5
 -- 1725
4 =>l(4),	--7
5 =>l(3),	--2
6 =>l(1),	--5
7 =>l(2),	--1
-- 7251
8 =>l(3),       --2
9 =>l(1),	--5
10 =>l(2),	--1
11 =>l(4),	--7
-- 2517
12 =>l(1),	--5
13 =>l(2),	--1
14 =>l(4),	--7
15 =>l(3));     --2
-- 5172
--Dupa care se reia de la 0

constant word2: mem1:=(
0 =>l(2),	--1
1 =>l(0),	--
2 =>l(0),	--
3 =>l(0),	--
 -- 1
4 =>l(0),	--
5 =>l(4),	--7
6 =>l(0),	--
7 =>l(0),	--
-- 7
8 =>l(0),       --
9 =>l(0),	--
10 =>l(3),	--2
11 =>l(0),	--
-- 2	
12 =>l(0),	--
13 =>l(0),	--
14 =>l(0),	--
15 =>l(1));     --5
-- 5

constant word3: mem2:=(
0 =>l(2),	--1
1 =>l(4),	--7
2 =>l(3),	--2
3 =>l(1),	--5
 -- 1725
4 =>l(0),	--
5 =>l(0),	--
6 =>l(0),	--
7 =>l(0));	--
-- space

-- begin architecture
begin
	
animation: process(CLK)	 -- clk to B8
variable i: integer :=0;
variable j: integer :=12;
begin
	if CLK='1' and CLK'event then 
		case SWITCH is	   -- case animations

------------------------------- 1st animation (10=st-dr in mirror)		
		when "10" =>
		if (counter2="1111000000000000") then
		if(AN(0)='0') then
			AN(0)<='1'; 
			CAT<=word(i+3);
			AN(3)<='0';
		elsif (AN(3)='0') then 
			AN(3)<='1';
			CAT<=word(i+2);   
			AN(2)<='0';
		elsif (AN(2)='0') then 
			AN(2)<='1';
			CAT<=word(i+1);   
			AN(1)<='0';
		elsif (AN(1)='0') then 
			AN(1)<='1';
			CAT<=word(i);   
			AN(0)<='0';
		end if;	 -- AN
		end if;  -- count2

	if (counter2="1111000000000000") then counter2 <= (others =>'0'); end if;
		 counter2 <= counter2 + 1;
		 counter1 <= counter1 + 1;
	if(i=16) then i:=0; end if;
	if (counter1="10111110101111000010111111") then i:=i+4; counter1 <= (others =>'0'); end if;
---------------------------------- stop 1st animation		

---------------------------------- 2nd animation(01=st-dr normal)
		when "01" =>
		if (counter2="1111000000000000") then
		if(AN(0)='0') then
			AN(0)<='1'; 
			CAT<=word(j);
			AN(3)<='0';
		elsif (AN(3)='0') then 
			AN(3)<='1';
			CAT<=word(j+1);   
			AN(2)<='0';
		elsif (AN(2)='0') then 
			AN(2)<='1';
			CAT<=word(j+2);   
			AN(1)<='0';
		elsif (AN(1)='0') then 
			AN(1)<='1';
			CAT<=word(j+3);   
			AN(0)<='0';
		end if;	 -- AN
		end if;	 -- count2
	if (counter2="1111000000000000") then counter2<="0000000000000000"; end if;
		 counter2 <= counter2 + 1;
		 counter1 <= counter1 + 1;
	if(j<0) then i:=15; end if;
	if (counter1="10111110101111000010111111") then j:=j-4; counter1 <= (others =>'0'); end if;
----------------------------------- stop 2nd animation		

----------------------------------- 3rd animation(11=appearance each letter in mirror)
		when "11" =>
		if (counter2="1111000000000000") then
		if(AN(0)='0') then
			AN(0)<='1'; 
			CAT<=word2(i);
			AN(3)<='0';
		elsif (AN(3)='0') then 
			AN(3)<='1';
			CAT<=word2(i+1);   
			AN(2)<='0';
		elsif (AN(2)='0') then 
			AN(2)<='1';
			CAT<=word2(i+2);   
			AN(1)<='0';
		elsif (AN(1)='0') then 
			AN(1)<='1';
			CAT<=word2(i+3);   
			AN(0)<='0';
		end if;	 -- AN
		end if;  -- count2
	if (counter2="1111000000000000") then counter2 <= (others =>'0'); end if;
		 counter2 <= counter2 + 1;
		 counter1 <= counter1 + 1;
	if(i=16) then i:=0; end if;
	if (counter1="10111110101111000010111111") then i:=i+4; counter1 <= (others =>'0'); end if;
----------------------------------- stop 3rd animation

----------------------------------- 4th animation(00=appearance each letter in mirror)
		when "00" =>
 		if (counter2="1111000000000000") then
		if(AN(0)='0') then
			AN(0)<='1'; 
			CAT<=word2(i+3);
			AN(3)<='0';
		elsif (AN(3)='0') then 
			AN(3)<='1';
			CAT<=word2(i+2);   
			AN(2)<='0';
		elsif (AN(2)='0') then 
			AN(2)<='1';
			CAT<=word2(i+1);   
			AN(1)<='0';
		elsif (AN(1)='0') then 
			AN(1)<='1';
			CAT<=word2(i);   
			AN(0)<='0';
		end if;	 -- AN
		end if;  -- count2
	if (counter2="1111000000000000") then counter2 <= (others =>'0'); end if;
		 counter2 <= counter2 + 1;
		 counter1 <= counter1 + 1;
	if(i=16) then i:=0; end if;
	if (counter1="10111110101111000010111111") then i:=i+4; counter1 <= (others =>'0'); end if;
---------------------------------- stop 4th animation		
		when others => 
		AN <="0000";
		CAT <= l(0);
		
		end case;
	end if; -- if clk
end process animation;
end architecture;