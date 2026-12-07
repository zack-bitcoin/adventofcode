{
    Lines[NR] = $0
}

function neg(s,     S, r){
    split(s, S, ",")
    if(substr(S[1], 1, 1) == "-"){
	r = "+"
    } else {
	r = "-"
    }
    r = r substr(S[1], 2) ","
    if(substr(S[2], 1, 1) == "+"){
	r = r"-"
    } else {
	r = r"+"
    }
    r = r substr(S[2], 2)
    return(r)
}

END {
    #print(value("SHOVEL"))
    #first off, change all the rules to the positive version, so we have fewer cases to handle.
    for(i=1; i<=NR; i++){
	if(match(Lines[i], /from/)){
	    split(Lines[i], L, " ")
	    if(substr(L[3], 1, 1) == "-"){
		Lines[i] = L[5] " is " neg(L[3]) " from " L[1]
	    }
	}
    }
    print("learn1")
    learn()




    if("X" in Values){
	print("done: " Values["X"])
    }
    if("WMDTGW" in Values){
	print("done: " Values["X"])
    }
    print("learn2")
    learn()

    if("X" in Values){
	print("done: " Values["X"])
    }
    print("learn3")
    learn()
    print("learn4")
    learn()
    if("X" in Values){
	print("done: " Values["X"])
    }

    s=0
    for(key in Values){
	s+=1
    }

    print("we still know that")
    for(i=1; i<= NR; i++){
	if(Lines[i]){
	    print(i ": " Lines[i])
	}
    }
    print("x:" Values["X"])
    print("wmdtgw: " Values["WMDTGW"])
    print(Values["MHGQ"]) #16556,10875
    print(Values["GJKMDD"]) #16695,11593
    print(Values["KRGGM"])
    print(Values["DHH"])
    print(Values["VSGR"])
    print(Values["BWRCW"])
    print(Values["RPQHRH"])
    print(Values["MJTGDT"])
    print(Values["VSH"])
    print(Values["MN"])
    print(Values["QRHC"])
    print(Values["DMCS"])
    print(Values["BTJTKM"])
    print(Values["CKCVJS"])
    print(Values["DHH"])
    print("found " s " values")
}

#841: X is +89,-200 from WMDTGW
#200: WMDTGW is between DHH and VSGR






#75: MSP is between _DMCS and *GJKMDD
#218: SC is between *MHGQ and MSP
#676: VSH is +131,+183 from SC
#104: MN is between VSH and MJTGDT
#293: _QQWGK is between MN and BTJTKM
#                175: BTJTKM is +148,+258 from VPSHJ
#                176: BTCMSQ is +142,-147 from BTJTKM
#                397: WKRKD is +20,+84 from VPSHJ
#561: NWRQW is +57,+31 from MR
#566: BTJTKM is +159,-195 from NWRQW
#                 196: HDRT is +16,+379 from NWRQW
#138: HTD is between MR and WCGHTJ
#183: HTD is +70,+27 from FTSDD
#             780: GNV is +189,-33 from QVC




#              32: NDRH is +62,-251 from HBWVC
#853: TBNMN is +106,+31 from WHG


#831: TBNMN is +106,-272 from TBC
#262: WQ is +41,-52 from TBNMN


#741: RHJ is between KVN and TBC
#850: NDRH is +5,+228 from KVN


#482: RBK is between BDWB and GJFHKT
#278: GJFHKT is +38,-133 from MDBWM
#213: MDBWM is between PGBGTJ and V
#211: PGBGTJ is +230,+246 from BNWDT
#860: FDD is +1,-182 from BNWDT
#73: FDD is +101,-117 from DFW

#69: NDRH is between CGH and DFW
#492: CGH is between *SBBMJ and VNQ
#264: VNQ is between *VMJM and GNV
#57: FTSDD is +146,+109 from GNV
#66: PB is +51,-84 from FTSDD
#844: PB is +16,+176 from PTHQD
#331: JNWFWD is between *CKCVJS and PTHQD
#855: KNBPHD is +258,-162 from JNWFWD
#514: KNBPHD is between QW and GBPP


#                 32: NDRH is +62,-251 from HBWVC
#57: FTSDD is +146,+109 from GNV
#66: PB is +51,-84 from FTSDD
#69: NDRH is between CGH and DFW
#                 72: SG is +119,-54 from V
#73: FDD is +101,-117 from DFW
#75: MSP is between DMCS and *GJKMDD
#93: VNQ is +279,-26 from RPG
#104: MN is between VSH and MJTGDT
#                 114: DHH is +67,+256 from QDVH
#                 133: TSCSD is +95,+169 from QQWGK
#138: HTD is between MR and WCGHTJ
#169: PMS is between VSGR and RHJ
#175: BTJTKM is +148,+258 from VPSHJ
#176: BTCMSQ is +142,-147 from BTJTKM
#180: NDCVPR is +89,-319 from V
#183: HTD is +70,+27 from FTSDD
#196: HDRT is +16,+379 from NWRQW
#200: WMDTGW is between DHH and VSGR
#211: PGBGTJ is +230,+246 from BNWDT
#213: MDBWM is between PGBGTJ and V
#218: SC is between *MHGQ and MSP
#                 238: VSGR is +161,+163 from SK
#262: WQ is +41,-52 from TBNMN
#264: VNQ is between VMJM and GNV
#                 268: QRHC is +107,-199 from DMCS
#293: QQWGK is between MN and BTJTKM
#278: GJFHKT is +38,-133 from MDBWM
#331: JNWFWD is between CKCVJS and PTHQD
#397: WKRKD is +20,+84 from VPSHJ
#447: JRBDF is between JCFNRQ and SBMKC
#464: RGKRT is +85,+238 from TSHN
#                 473: NK is +36,-6 from PMS
#482: RBK is between BDWB and GJFHKT
#492: CGH is between SBBMJ and VNQ
#514: KNBPHD is between QW and GBPP
#561: NWRQW is +57,+31 from MR
#566: BTJTKM is +159,-195 from NWRQW
#568: PMS is between TSHN and SJQGK
#626: GJFHKT is between KMCHN and DHTVH
#630: HM is between PPCJ and HGKFF
#654: HSWDSF is between PBNWRH and DMCS
#676: VSH is +131,+183 from SC
#741: RHJ is between KVN and TBC
#772: PTB is +49,-244 from JTGMM
#                780: GNV is +189,-33 from QVC
#826: MJTGDT is +102,+66 from DHH
#831: TBNMN is +106,-272 from TBC
#840: RGKRT is +248,-238 from HM
#841: X is +89,-200 from WMDTGW
#844: PB is +16,+176 from PTHQD
#850: NDRH is +5,+228 from KVN
#853: TBNMN is +106,+31 from WHG
#855: KNBPHD is +258,-162 from JNWFWD
#860: FDD is +1,-182 from BNWDT



#133: TSCSD is +95,+169 from QQWGK
#153: PTB is between WFWRGM and QQWGK
#447: JRBDF is between JCFNRQ and QQWGK

#537: WMDTGW is between BWRCW and RPQHRH
#246: KRGGM is +89,-200 from BWRCW

#826: MJTGDT is +102,+66 from DHH
#238: VSGR is +161,+163 from SK
#328: VRMMDH is +89,-200 from RPQHRH
#114: DHH is +67,+256 from QDVH

function is_in(a, s,      M, S, i){
    M = split(s, S, " ")
    for(i=1; i<=M; i++){
	if(S[i] == a){return(1)}
    }
    return(0)
}

function learn_pairs(      NR1, i, j, fact1, fact2, F1, F2){
    print("pair learning " NR)
    NR1 = NR
    for(i=1; i<=NR1; i++){
	#print("pair learning loop " i "/" NR1)
	for(j=1; j<=NR1; j++){
	    fact1 = Lines[i]
	    fact2 = Lines[j]
	    if((fact1) && (fact2) && (!(i == j))){
		split(fact1, F1, " ")
		split(fact2, F2, " ")
		if(match(fact1, /from/) && match(fact2, /from/) && (F1[1] == F2[1]) && (F1[3] == F2[3])){
		    #if 2 points are equadistant from a 3rd point, then they are the same point
		    if(!(F1[5] == F2[5])){
			print("replace " F1[5] " with " F2[5])
			replace_in_lines(F1[5], F2[5])
		    }
		} else if(match(fact1, /from/) && (match(fact2, /from/)) && (F1[5] == F2[5]) && (F1[3] == F2[3])){
		    #if 1 point is equadistant to 2 other points, then those two points are the same.
		    if(!(F1[1] == F2[1])){
			print("replace " F1[1] " with " F2[1])
			replace_in_lines(F1[1], F2[1])
		    }
		} else if(match(fact1, /from/) && (match(fact2, /from/)) && (F1[1] == F2[5])){
		    #a is +1,-2 from b
		    #c is +0,+1 from a

		    add_if_new(F2[1] " is " add(F1[3], F2[3]) " from " F1[5])
		    
		} else if(match(fact1, /from/) && (match(fact2, /from/)) && (F1[1] == F2[1])){
		    #a is +1,-2 from b
		    #a is +0,+1 from c
		    add_if_new(F1[5] " is " subtract(F2[3], F1[3]) " from " F2[5])
		} else if(match(fact1, /from/) && (match(fact2, /from/)) && (F1[5] == F2[5])){
		    #b is +1,-2 from a
		    #c is +0,+1 from a
		    add_if_new(F1[1] " is " subtract(F1[3], F2[3]) " from " F2[1])
		} else if(match(fact1, /from/) && (match(fact2, /between/))){
		    #print(F1[1], F1[5], fact2)
		    if(is_in(F1[1], fact2) && is_in(F1[5], fact2)){
		    #if we know the distance between a pair of points that is part of a trio, then we know the distances between the other pairs as well.
			print("simplify trio check")
			split(fact2, F2, " ")
			if((F1[1] == F2[4]) && (F1[5] == F2[1])){
			    add_if_new(F2[1] " is " F1[3] " from " F2[6])
			    exit
			} else if ((F1[1] == F2[1]) && (F1[5] == F2[4])){
			    add_if_new(F2[6] " is " F1[3] " from " F2[1])
			    print("learn pairs 2")
			    exit
			} else if ((F1[1] == F2[1]) && (F1[5] == F2[6])){
			    #we want 1/2 this distance
			    print("half distance case")
			    exit

			} else if ((F1[1] == F2[6]) && (F1[5] == F2[1])){
			    add_if_new(F1[5] " is " F1[3] " from " F2[4])
			    print("learn pairs 3")
			    exit
			} else if ((F1[1] == F2[4]) && (F1[5] == F2[6])){
			    print("half distance case 2")
			    exit
			} else if ((F1[1] == F2[6]) && (F1[5] == F2[4])){
			    print("learn pairs 4")
			    exit
			}
			print(fact1)
			print(fact2)
			print(F1[1], F1[5])
			print("trio failure")
			exit
		    }
		}
		if(match(fact1, /from/) && (match(fact2, /from/)) && (F1[5] == F2[1]) && (F1[3] == neg(F2[3]))){
		    if(!(F1[1] == F2[5])){
			print("found pair here")
			exit
			Lines[i] = ""
			Lines[j] = ""
			#newline = F1[1] " is +0,+0 from " F2[5]
			#add_if_new(newline)
			replace_in_lines(F1[1], F2[5])
			#NR+=1
		    }
		} else if(match(fact1, /between/) && match(fact2, /between/) && (F1[1] == F2[1]) && ((F1[4] == F2[6]))){
		    #a, b, c,  a, d, b
			replace_in_lines(F1[6], F2[4])
			#Lines[i] = ""
			#Lines[j] = ""
		} else if(match(fact1, /between/) && match(fact2, /between/) && (F1[1] == F2[1]) && ((F1[6] == F2[4]))){
		    #a, b, c,  a, c, d
			replace_in_lines(F1[4], F2[6])
			#Lines[i] = ""
			#Lines[j] = ""
		} else if(match(fact1, /between/) && match(fact2, /between/) && same_pair(F1[4], F1[6], F2[4], F2[6])){
		    #if 2 points are in the middle of the same pair of points, then they are the same point
		    #a b c d b c
		    #a b c d c b
		    if(!(F1[1] == F2[1])){
			replace_in_lines(F1[1], F2[1])
		    }
		    #Lines[i] = ""
		    #Lines[j] = ""
		} else if(match(fact1, /between/) && match(fact2, /between/) && (F1[1] == F2[1]) &&  (F1[6] ==  F2[6])){
		    #a b c, a d c
		    
		    if(!(F1[4] == F2[4])){
			replace_in_lines(F1[4], F2[4])
		    }
		    #Lines[i] = ""
		    #Lines[j] = ""
		} else if(match(fact1, /between/) && match(fact2, /between/) && (F1[1] == F2[1]) && (F1[4] == F2[4])) {
		    #a b c, a b d
		    if(!(F1[6] == F2[6])){
			replace_in_lines(F1[6], F2[6])
		    }
		    #Lines[i] = ""
		    #Lines[j] = ""
		} else if (match(fact1, /between/) && match(fact2, /between/) && (F1[1] == F2[6]) && (F1[6] == F2[4])){
		    #half middle case unhandled
		} else if (match(fact1, /between/) && match(fact2, /between/) && (F1[4] == F2[6]) && (F1[6] == F2[1])){
		    #half middle case unhandled
		} else if(match(fact1, /between/) && match(fact2, /between/) && share_two(F1[1], F1[4], F1[6], F2[1], F2[4], F2[6])){
#DCWKCK is between FR and CCVK
#HVSN is between CCVK and DCWKCK
		    print("share two case")
		    print(fact1)
		    print(fact2)
		    exit #F _ D H C
		}
	    }
	}
    }
}
function share_two(a1, b1, c1, a2, b2, c2,     sum){
    sum = 0
    if(a1 == a2){ sum += 1}
    if(a1 == b2){ sum += 1}
    if(a1 == c2){ sum += 1}
    if(b1 == a2){ sum += 1}
    if(b1 == b2){ sum += 1}
    if(b1 == c2){ sum += 1}
    if(c1 == a2){ sum += 1}
    if(c1 == b2){ sum += 1}
    if(c1 == c2){ sum += 1}
    return(sum == 2)
}
function same_pair(a1, b1, a2, b2){
    if((a1 == a2) && (b1 == b2)){
	return(1)
    }
    if((a1 == b2) && (a2 == b1)){
	return(1)
    }
    return(0)
}
function replace_in_lines(a, b,     i, l, M, j, r){
    if(a == b){
	return(0)
    }
    print("replace in lines " a, b)
    for(i=1; i<=NR; i++){
	l = Lines[i]
	M = split(l, L, " ")
	for(j=1; j<=M; j++){
	    if(L[j] == a){
		#print("replacing")
		L[j] = b
	    }
	}
	r = ""
	for(j=1; j<=M; j++){
	    r = r " " L[j]
	}
	Lines[i] = substr(r, 2)
    }
}
function add_if_new(line,       i, L){
    if(match(line, /from/)){
	split(line, L, " ")
	if(L[1] == L[5]){
	    return(0)
	}
    }
    for(i=1; i<=NR; i++){
	if(line == Lines[i]){
	    #print("not new " line)
	    #exit
	    return(0)
	}
    }
    Lines[NR+1] = line
    print("learned: " Lines[NR+1], NR+1)
    NR+=1
    return(0)
}

function learn(          learned, fact, F, k1, k2, k3, i){
    if("X" in Values){
	print("done:" Values["X"])
	exit
    }
    print("learning " NR)
    learned = 0
    for(i=1; i<=NR; i++){
	fact = Lines[i]
	if(fact){
	    #print("attempt to learn from: " fact)
	}
	split(fact, F, " ")
	if(fact == ""){
	} else if(match(fact, /at/)){
	    print("1 learned " F[1] " is at " F[4])
	    learned = 1
	    Values[F[1]] = F[4]
	    #Lines[i] = ""
	} else if(match(fact, /from/)){
	    k1 = F[1]
	    k2 = F[5]
	    if(k1 in Values){
		#print("sum 2, " k1, Values[k1], F[3])
		if(!(k2 in Values)){
		Values[k2] = sum(Values[k1], neg(F[3]))
		print("2 learned " k2 " is at " Values[k2])
		learned = 1
		#Lines[i] = ""
		}
	    } else if (k2 in Values){
		#print("sum 3")
		if(!(k1 in values)){
		Values[k1] = sum(Values[k2], F[3])
		print("3 learned " k1 " is at " Values[k1])
		learned = 1
		#Lines[i] = ""
		}
	    } else {
		#print("neither " k1 " nor " k2 " is known")
	    }
	} else if(match(fact, /between/)){
	    k1 = F[1]
	    k2 = F[4]
	    k3 = F[6]
	    #print("between " k1, k2, k3, "v1:" Values[k1], "v2:" Values[k2], "v3:" Values[k3])
	    if((k2 in Values) && (k3 in Values)){
		Values[k1] = middle(Values[k2], Values[k3])
		print("4 learned " k1 " is at " Values[k1])
		learned = 1
		#Lines[i] = ""
	    } else if ((k1 in Values) && (k3 in Values)){
		delta = subtract(Values[k1], Values[k3])
		Values[k2] = sum(Values[k1], delta)
		print("5 learned " k2 " is at " Values[k2])
		learned = 1
		#Lines[i] = ""
	    } else if ((k1 in Values) && (k2 in Values)){
		delta = subtract(Values[k1], Values[k2])
		print("sum 6")
		Values[k3] = sum(Values[k1], delta)
		print("6 learned " k3 " is at " Values[k3])
		learned = 1
		#Lines[i] = ""
	    } else {
		if(!(k1 in Values)){
		    #print(k1 " is unknown")
		}
		if(!(k2 in Values)){
		    #print(k2 " is unknown")
		}
		if(!(k3 in Values)){
		    #print(k3 " is unknown")
		}
	    }
	}
    }
    if(learned){
	learn_pairs()
	learn_equadistants()
	learn()
    }
}
function learn_equadistants(){
    NR1 = NR
    #if 2 pairs of points are equidistant
    print("pairs of equidistant points\n")
    for(i=1; i<=NR1; i++){
	for(j=i+1; j<=NR1; j++){
	    if(Lines[i] == Lines[j]){
		Lines[j] = ""
	    } else if(match(Lines[i], /from/) && match(Lines[j], /from/)){
		split(Lines[i], L1, " ")
		split(Lines[j], L2, " ")
		if(L1[3] == L2[3]){
		    #print(Lines[i] "_"Lines[j])
		    #print(L1[5], L2[5], L1[1], L2[1])
		    for(k=1; k<=NR1; k++){
			if((is_in(L1[5], Lines[k]) && is_in(L2[5], Lines[k]))){
			    k1 = k
			    split(Lines[k], L3, " ")
			}
			if((is_in(L1[1], Lines[k]) && is_in(L2[1], Lines[k]))){
			    k2 = k
			    split(Lines[k], L4, " ")
			}
		    }
		    if(k1 && k2){

			line = L4[1] " is " L1[3] " from " L3[1]
			print("l1: " Lines[i])
			print("l2: " Lines[j])
			print("l3: " Lines[k1])
			print("l4: " Lines[k2])
			print("newline: " line)
			Lines[k1] = 0
			Lines[k2] = 0
			add_if_new(line)
		    }
		    k1 = 0
		    k2 = 0
		}
	    }
	}
    }
}

function add(a, b,     A, B, c1, c2, r){
    split(a, A, ",")
    split(b, B, ",")
    c1 = A[1] + B[1]
    c2 = A[2] + B[2]
    r = ""
    if(c1 > 0){
	r = "+" c1 ","
    } else {
	r = "-" (-c1) ","
    }
    if(c2 > 0){
	r = r "+" c2
    } else {
	r = r "-" (-c2)
    }
    return(r)
}
function subtract(a, b,     A, B, c1, c2, r){
    split(a, A, ",")
    split(b, B, ",")

    c1 = A[1] - B[1]
    c2 = A[2] - B[2]
    r = ""
    if(c1 > 0){
	r = "+" c1 ","
    } else {
	r = "-" (-c1) ","
    }
    if(c2 > 0){
	r = r "+" c2
    } else {
	r = r "-" (-c2)
    }
    return(r)
}



function sum(a, delta,      A, D, sign1, sign2, r1, r2){
    split(a, A, ",")
    split(delta, D, ",")
    sign1 = substr(D[1], 1, 1)
    sign2 = substr(D[2], 1, 1)
    if(sign1 == "+"){
	r1 = A[1] + substr(D[1], 2)
    } else if (sign1 == "-"){
	r1 = A[1] - substr(D[1], 2)
    }
    if(sign2 == "+"){
	r2 = A[2] + substr(D[2], 2)
    } else if (sign2 == "-"){
	r2 = A[2] - substr(D[2], 2)
    }
    #print(a " plus " delta " equals " r1 "," r2)
    if(!(r1)){
	print("sum error 1 " a, delta)
	exit
    }
    if(!(r2)){
	print("sum error")
	exit
    }
    return(r1 "," r2)
}
function middle(a, b,        r1, r2){
    split(a, A, ",")
    split(b, B, ",")
    r1 = int((A[1] + B[1])/2) 
    r2 = int((A[2] + B[2])/2)
    return(r1 "," r2)
}
