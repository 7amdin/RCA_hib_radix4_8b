library ieee;
use ieee.std_logic_1164.all;

entity hib_halfadder_xor is 
     port (A1, A0, B1, B0: in std_logic;
            cout, S1, S0 :  out std_logic
          );
end hib_halfadder_xor; 


architecture rtl1 of hib_halfadder_xor is 

signal xor_a1b1, xor_a1a0, xor_a0b0, mux_3, mux_2, mux_1 : std_logic;
    
BEGIN 
        xor_a1b1 <= A1 xor B1;
        xor_a1a0 <= A1 xor A0;
        xor_a0b0 <= A0 xor B0;
                        
        mux_1 <= xor_a0b0 when (xor_a1a0 = '0') else NOT (xor_a1b1);   
                       
        S0 <= mux_1;
        
        mux_2 <= xor_a1b1 when (xor_a1a0 = '0') else NOT (xor_a0b0);
        
        S1 <= mux_2;
		
	mux_3 <= B1 when (xor_a1b1 = '0') else (xor_a1a0 AND xor_a0b0);
        
        cout <= mux_3;

END rtl1;    


library ieee;
use ieee.std_logic_1164.all;

entity hib_fulladder_xor is 
     port (cin, A1, A0, B1, B0: in std_logic;
            cout, S1, S0 :  out std_logic
          );
end hib_fulladder_xor; 


architecture rtl2 of hib_fulladder_xor is 

signal xor_a1b1, xor_a1a0, xor_a1a0cin, xor_a0b0, xor_a0b1, xor_a0b1cin, mux_4, mux_3, mux_2, mux_1 : std_logic;
    
BEGIN 
        
        xor_a1a0 <= A1 xor A0;
        xor_a1a0cin <= A1 XOR A0 XOR cin;
        xor_a0b0 <= A0 xor B0;
        xor_a0b1 <= A0 xor B1;
        xor_a0b1cin <= A0 XOR B1 XOR cin;
        xor_a1b1 <= A1 XOR B1;
                                
        mux_1 <= (xor_a0b0) when (xor_a1a0cin = '0') else (xor_a0b1 XOR cin);   
                       
        S0 <= mux_1;
        
        mux_2 <= xor_a0b1 when (xor_a1a0cin = '0') else (xor_a0b0 XOR (NOT cin));
        
        S1 <= mux_2;
        
        mux_3 <= (xor_a0b0 XOR cin) when (xor_a0b1cin = '0') else (xor_a1a0);
        
        mux_4 <= B1  when (xor_a1b1 = '0') else mux_3;
        
        cout <= mux_4;

END rtl2;    

library ieee;
use ieee.std_logic_1164.all;


entity hib_bitsadder_xor is 
     port (cin, A1, A0: in std_logic;
            S1, S0 :  out std_logic
          );
end hib_bitsadder_xor; 


architecture rtl3 of hib_bitsadder_xor is 

signal xor_a1a0, xor_cina1, mux_1, mux_2: std_logic;
    
BEGIN 
        xor_a1a0 <= A0 XOR A1;
        xor_cina1 <= cin XOR A1;
                
        mux_1 <= xor_cina1 when (xor_a1a0 = '0') else A0;
        
        S0 <= mux_1;
        
        mux_2 <= A0 when (xor_a1a0 = '0') else xor_cina1;
	        
        S1 <= mux_2;

END rtl3; 


library ieee;
use ieee.std_logic_1164.all;


entity hib_bitsadder_npp_xor is 
     port (cin, A1, A0, B1, B0: in std_logic;
            S1, S0 :  out std_logic
          );
end hib_bitsadder_npp_xor; 


architecture rtl4 of hib_bitsadder_npp_xor is 


signal xor_a1a0cin, xor_a1b0, xor_a0b1, xor_a0b1cin, mux_2, mux_1 : std_logic;
    
BEGIN 
        xor_a1a0cin <= A1 xor A0 xor cin;
        xor_a1b0 <= A1 xor B0;
        xor_a0b1 <= A0 xor B1;
        xor_a0b1cin <= A0 xor B1 xor cin;
                        
        mux_1 <= A0 when (xor_a1a0cin = '0') else xor_a0b1cin;   
                       
        S0 <= mux_1;
        
        mux_2 <= xor_a0b1 when (xor_a1a0cin = '0') else xor_a1b0;
        
        S1 <= mux_2;
		
	
END rtl4; 

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY multtipo1 IS
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END multtipo1;

ARCHITECTURE RCAcomportamento3m28b OF multtipo1 IS

SIGNAL i1, i2, i3, i4, i5: STD_LOGIC;

BEGIN
	i1 <= A0 AND B0; 
	i2 <= A1 AND B1; 
	S0 <= i1 XOR i2; 
	S2 <= i2;
        i3 <= A1 AND B0; 
	i4 <= A0 AND B1; 
	S1 <= i3 XOR i4;
        i5 <= NOT (A0 OR B0);
	S3 <= i2 AND i5;
	 
END RCAcomportamento3m28b;

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY multtipo2a IS -- A positivo e B negativo
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END multtipo2a;

ARCHITECTURE RCAcomportamento4m28b OF multtipo2a IS

SIGNAL q1, q2, q3, q4, q5, q6: STD_LOGIC;

BEGIN
	
        q1 <= A0 AND B0; 
	q2 <= A1 AND B1; 
	S0 <= q1 XOR q2; 
	q3 <= A1 AND B0; 
	q4 <= A0 AND B1; 
	S1 <= q3 XOR q4; 
	S3 <= q2 OR q4; 
	q5 <= NOT A0; 
	q6 <= q5 AND B0; 
	S2 <= q2 AND q6; 

END RCAcomportamento4m28b;

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY multtipo2b IS -- A negativo e B positivo
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END multtipo2b;

ARCHITECTURE RCAcomportamento5m28b OF multtipo2b IS

SIGNAL q1, q2, q3, q4, q5, q6: STD_LOGIC;

BEGIN
	q1 <= A0 AND B0; 
	q2 <= A1 AND B1; 
	S0 <= q1 XOR q2; 
	q3 <= A1 AND B0; 
	q4 <= A0 AND B1; 
	S1 <= q3 XOR q4; 
	S3 <= q2 OR q3;
	q5 <= NOT B0;
	q6 <= q5 AND A0; 
        S2 <= q2 AND q6;  
		
END RCAcomportamento5m28b;

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY multtipo3 IS
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END multtipo3;

ARCHITECTURE RCAcomportamento6m28b OF multtipo3 IS

SIGNAL m1, m2, m3, m4, m5, m6, m7, m8: STD_LOGIC;

BEGIN
	m1 <= A1 AND B1; 
	m2 <= A0 AND B0; 
	S0 <= m1 XOR m2;
	S2 <= m1 AND m2; 
	m3 <= A0 AND B1; 
        m4 <= A1 AND B0;
	S1 <= m3 XOR m4; 
	m5 <= NOT A1;
        m6 <= NOT B1;
        m7 <= m3 AND m5;
        m8 <= m4 AND m6;
	S3 <= m7 OR m8;
        
	
END RCAcomportamento6m28b;

----- File my_components.vhd: ---------------
 LIBRARY ieee;
 USE ieee.std_logic_1164.all;

 PACKAGE my_componentshibm2 IS

COMPONENT hib_halfadder_xor is 
     port (A1, A0, B1, B0: in std_logic;
            cout, S1, S0 :  out std_logic
          );
END COMPONENT;

COMPONENT hib_fulladder_xor is 
     port (cin, A1, A0, B1, B0: in std_logic;
            cout, S1, S0 :  out std_logic
          );
end  COMPONENT;

COMPONENT hib_bitsadder_xor is 
     port (cin, A1, A0: in std_logic;
            S1, S0 :  out std_logic
          );
end COMPONENT;


COMPONENT hib_bitsadder_npp_xor is 
     port (cin, A1, A0, B1, B0: in std_logic;
            S1, S0 :  out std_logic
          );
end COMPONENT;


COMPONENT multtipo1 IS
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT multtipo2a IS
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT multtipo2b IS
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT multtipo3 IS
	PORT (A1, A0, B1, B0: IN STD_LOGIC;
		S3, S2, S1, S0: OUT STD_LOGIC
	);
END COMPONENT;


END my_componentshibm2;

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.my_componentshibm2.all;

ENTITY operando1hibm2 IS
	PORT (X1, X0, Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0: IN STD_LOGIC;
		h9, h8, h7, h6, h5, h4, h3, h2, h1, h0: OUT STD_LOGIC
	);
END operando1hibm2;

ARCHITECTURE RCAcomportamento12m28b OF operando1hibm2 IS

SIGNAL l3, l2, l7, l6, l5, l4: STD_LOGIC;
SIGNAL j0, j1, j2, l11, l10, l9, l8: STD_LOGIC;
SIGNAL l15, l14, l13, l12: STD_LOGIC;

BEGIN
	stage_0: multtipo1 port map (X1, X0, Y1, Y0, l3, l2, h1, h0);
        stage_1: multtipo1 port map (X1, X0, Y3, Y2, l7, l6, l5, l4);
	stage_2: multtipo1 port map (X1, X0, Y5, Y4, l11, l10, l9, l8);
	stage_3: multtipo2a port map (X1, X0, Y7, Y6, l15, l14, l13, l12);
        stage_4: hib_halfadder_xor port map (l3, l2, l5, l4, j0, h3, h2);
        stage_5: hib_fulladder_xor port map (j0, l9, l8, l7, l6, j1, h5, h4);
        stage_6: hib_fulladder_xor port map (j1, l13, l12, l11, l10, j2, h7, h6);
        stage_7: hib_bitsadder_xor port map (j2, l15, l14, h9, h8);
	
END RCAcomportamento12m28b;


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.my_componentshibm2.all;

ENTITY operando2hibm2 IS
	PORT (X1, X0, Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0: IN STD_LOGIC;
		h13, h12, h11, h10, h9, h8, h7, h6, h5, h4, h3, h2, h1, h0: OUT STD_LOGIC
	);
END operando2hibm2;

ARCHITECTURE RCAcomportamento13m28b OF operando2hibm2 IS

SIGNAL temp, l3, l2, l7, l6, l5, l4: STD_LOGIC;
SIGNAL j0, j1, j2, l11, l10, l9, l8: STD_LOGIC;
SIGNAL l15, l14, l13, l12, G3, G2, G1, G0: STD_LOGIC;

BEGIN


	stage_0: multtipo2b port map (X1, X0, Y1, Y0, l3, l2, h1, h0);
    stage_1: multtipo2b port map (X1, X0, Y3, Y2, l7, l6, l5, l4);
	stage_2: multtipo2b port map (X1, X0, Y5, Y4, l11, l10, l9, l8);
    stage_3: multtipo3 port map (X1, X0, Y7, Y6, l15, l14, l13, l12);
	stage_4: hib_halfadder_xor port map (l3, l2, l5, l4, j0, h3, h2);
    stage_5: hib_bitsadder_npp_xor port map (j0, l7, l6, l3, '0', G1, G0); 
	stage_6: hib_halfadder_xor port map (l9, l8, G1, G0, j1, h5, h4);
	stage_9: hib_bitsadder_npp_xor port map (j1, l11, l10, G1, '0', G3, G2);
    stage_10: hib_halfadder_xor port map (l13, l12, G3, G2, j2, h7, h6);
	stage_11: hib_bitsadder_npp_xor port map (j2, l15, l14, G3, '0', h9, h8);
        	
END RCAcomportamento13m28b;


----- File my_components1.vhd: ---------------
 LIBRARY ieee;
 USE ieee.std_logic_1164.all;

PACKAGE my_components1hibm2 IS

COMPONENT operando1hibm2 IS
	PORT (X1, X0, Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0: IN STD_LOGIC;
		h9, h8, h7, h6, h5, h4, h3, h2, h1, h0: OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT operando2hibm2 IS
	PORT (X1, X0, Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0: IN STD_LOGIC;
		h9, h8, h7, h6, h5, h4, h3, h2, h1, h0: OUT STD_LOGIC
	);
END COMPONENT;

end my_components1hibm2;

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.my_componentshibm2.all;
USE work.my_components1hibm2.all;


ENTITY RCA_hib_radix4_8b IS
	PORT (A, B: IN STD_LOGIC_VECTOR (7 DOWNTO 0);
	      S: OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
		);
END RCA_hib_radix4_8b;

ARCHITECTURE RCAcomportamento14m28b OF RCA_hib_radix4_8b IS

Signal W0, W1, W2, W3: Std_Logic_Vector(9 downto 0);
Signal F0, F1: std_logic_vector (7 downto 0);
Signal COUT0, COUT1, COUT2: std_logic_vector (3 downto 0);


BEGIN

stage_0: operando1hibm2 port map (A(1), A(0), 
                   B(7), B(6), B(5), B(4), B(3), B(2), B(1), B(0), 
                   W0(7), W0(6), W0(5), W0(4), W0(3), W0(2), W0(1), W0(0), S(1), S(0));

stage_1: operando1hibm2 port map (A(3), A(2), 
                   B(7), B(6), B(5), B(4), B(3), B(2), B(1), B(0), 
                   W1(9), W1(8), W1(7), W1(6), W1(5), W1(4), W1(3), W1(2), W1(1), W1(0));

stage_2: operando1hibm2 port map (A(5), A(4), 
                   B(7), B(6), B(5), B(4), B(3), B(2), B(1), B(0), 
		   W2(9), W2(8), W2(7), W2(6), W2(5), W2(4), W2(3), W2(2), W2(1), W2(0));
	
stage_3: operando2hibm2 PORT MAP (A(7), A(6),
                   B(7), B(6), B(5), B(4), B(3), B(2), B(1), B(0),
                   W3(9), W3(8), W3(7), W3(6), W3(5), W3(4), W3(3), W3(2), W3(1), W3(0));

-- RCA tree	

stage_4RCA: hib_halfadder_xor PORT MAP(W0(1), W0(0), W1(1), W1(0), COUT0(0), S(3), S(2)); 
stage_5RCA: hib_fulladder_xor PORT MAP(COUT0(0), W0(3), W0(2), W1(3), W1(2), COUT0(1), F0(1), F0(0)); 
stage_6RCA: hib_fulladder_xor PORT MAP(COUT0(1), W0(5), W0(4), W1(5), W1(4), COUT0(2), F0(3), F0(2)); 
stage_7RCA: hib_fulladder_xor PORT MAP(COUT0(2), W0(7), W0(6), W1(7), W1(6), COUT0(3), F0(5), F0(4)); 
stage_8RCA: hib_bitsadder_npp_xor PORT MAP(COUT0(3), W0(7), '0', W1(9), W1(8), F0(7), F0(6)); 

stage_9RCA: hib_halfadder_xor PORT MAP(F0(1), F0(0), W2(1), W2(0), COUT1(0), S(5), S(4)); 
stage_10RCA: hib_fulladder_xor PORT MAP(COUT1(0), F0(3), F0(2), W2(3), W2(2), COUT1(1), F1(1), F1(0)); 
stage_11RCA: hib_fulladder_xor PORT MAP(COUT1(1), F0(5), F0(4), W2(5), W2(4), COUT1(2), F1(3), F1(2)); 
stage_12RCA: hib_fulladder_xor PORT MAP(COUT1(2), F0(7), F0(6), W2(7), W2(6), COUT1(3), F1(5), F1(4)); 
stage_13RCA: hib_bitsadder_npp_xor PORT MAP(COUT1(3), F0(7), '0', W2(9), W2(8), F1(7), F1(6)); 

stage_14RCA: hib_halfadder_xor PORT MAP(F1(1), F1(0), W3(1), W3(0), COUT2(0), S(7), S(6)); 
stage_15RCA: hib_fulladder_xor PORT MAP(COUT2(0), F1(3), F1(2), W3(3), W3(2), COUT2(1), S(9), S(8)); 
stage_16RCA: hib_fulladder_xor PORT MAP(COUT2(1), F1(5), F1(4), W3(5), W3(4), COUT2(2), S(11), S(10)); 
stage_17RCA: hib_fulladder_xor PORT MAP(COUT2(2), F1(7), F1(6), W3(7), W3(6), COUT2(3), S(13), S(12)); 
stage_18RCA: hib_bitsadder_npp_xor PORT MAP(COUT2(3), F1(7), '0', W3(9), W3(8), S(15), S(14)); 

        		
END RCAcomportamento14m28b;
	
	
	