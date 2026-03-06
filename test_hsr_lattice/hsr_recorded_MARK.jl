export hsr_mark
function hsr_mark(sx::Vector{Float64}, sy::Vector{Float64}, w::Float64)  
    yrotation1 = YROTATION(2.50000000000000014e-02) #angle
    sc_lens1 = SC_lens("sc_lens1", sx[1], sy[1], w, 57.2) #len
    drift1 = DRIFT(true, 2.0)
    translation1 = TRANSLATION(-5.00104192714922943e-02, 0.0) # only dx in hsr
    yrotation2 = YROTATION(-2.50000000000000014e-02) #angle
    drift2 = DRIFT(true, 3.2993748371982043) #len
    kquad1 = QUAD(true, 1.8, -0.083018639975902) #len, k1
    drift3 = DRIFT(true, 0.4999999999999991)
    kquad2 = QUAD(true, 1.4, -0.083018639975902)
    drift4 = DRIFT(true, 1.5)
    kquad3 = QUAD(true, 4.5, 0.028769941651938916)
    drift5 = DRIFT(true, 23.000625162801796)
    kquad4 = QUAD(true, 1.5, 0.0058543264790516325)
    drift6 = DRIFT(true, 0.5)
    drift_crabcvt = DRIFT(true, (15.2 - 4.0)/2)
    drift_crabcvt1 = DRIFT(true, 4.0)
    #crabcavity1 = CrabCavity(f=200.0e6, kick_strength = -0.0003876287347981857, strength_factors=SVector(4.0/3.0, -1.0/3.0), phi=0.0)
    drift_crabcvt1_1 = DRIFT(true, (15.2 - 4.0)/2) # 2 drift: 5.6+0.5
    drift8 = DRIFT(true, 0.5)
    kquad5 = QUAD(true, 1.5, 0.0264808618055792)
    sc_lens2 = SC_lens("sc_lens2", sx[2], sy[2], w, 16.668678088423803)
    drift10 = DRIFT(true, 16.668678088423803)
    sc_lens3 = SC_lens("sc_lens3", sx[3], sy[3], w, 3.700044554542231)

    #ssbend1 = SimpleSBEND(true, 3.7000445545422247, -0.017)
    sbend1 = SBEND(true, 3.7000445545422247, -0.017, -0.0085, -0.0085, (0.0, 0.0, 0.0, 0.0)) #len, angle, e1, e2, PolynomB, PolynomA
    sc_lens4 = SC_lens("sc_lens4", sx[4], sy[4], w, 1.0)
    drift11 = DRIFT(true, 1.0)
    sc_lens5 = SC_lens("sc_lens5", sx[5], sy[5], w, 29.537996894514706)
    kquad6 = QUAD(true, 1.5, -0.07226658354271716)
    drift12 = DRIFT(true, 7.699545894514699)
    kquad7 = QUAD(true, 0.75, 0.051933404287653466)
    drift13 = DRIFT(true, 0.13007550000000379)
    kquad8 = QUAD(true, 1.811949, 0.09162681421434683)
    drift14 = DRIFT(true, 13.850843500000002)
    kquad9 = QUAD(true, 0.75, -0.025966702143826733)
    drift15 = DRIFT(true, 0.13104999999998768)
    kquad10 = QUAD(true, 1.11, -0.08803535723678176)
    drift16 = DRIFT(true, 1.8045330000000206)
    sc_lens6 = SC_lens("sc_lens6", sx[6], sy[6], w, 31.492836237529175)

    #ssbend2 = SimpleSBEND(true, 3.700002081595341, 0.003674538709966448)
    sbend2 = SBEND(true, 3.700002081595341, 0.003674538709966448, 0.001837269354983224, 0.001837269354983224, (0.0, 0.0, 0.0, 0.0))
    drift17 = DRIFT(true, 0.923610999999994)
    kquad11 = QUAD(true, 0.75, 0.025966702143826733)
    drift18 = DRIFT(true, 0.13104999999998768)
    kquad12 = QUAD(true, 1.11, 0.08573259111211842)
    drift19 = DRIFT(true, 3.089981828180015)

    #ssbend3 = SimpleSBEND(true, 6.915999880527922, 0.028514815544784158)
    sbend3 = SBEND(true, 6.915999880527922, 0.028514815544784158, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift20 = DRIFT(true, 3.0901098281800046)
    kquad13 = QUAD(true, 0.929744, -0.07159153156668992)
    drift21 = DRIFT(true, 1.0108986329019558)

    #ssbend4 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend4 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift22 = DRIFT(true, 1.010770632901938)
    kquad14 = QUAD(true, 1.11, -0.03280775561046414)
    drift23 = DRIFT(true, 1.821814632901976)

    #ssbend5 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend5 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens7 = SC_lens("sc_lens7", sx[7], sy[7], w, 1.821814632901976)
    drift24 = DRIFT(true, 1.821814632901976)

    sc_lens8 = SC_lens("sc_lens8", sx[8], sy[8], w, 1.1100000000000136)
    kquad15 = QUAD(true, 1.11, 0.09765754532799617)
    sc_lens9 = SC_lens("sc_lens9", sx[9], sy[9], w, 1.826257589959937)
    drift25 = DRIFT(true, 1.826257589959937)
    sc_lens10 = SC_lens("sc_lens10", sx[10], sy[10], w, 55.814443778461)

    #ssbend6 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend6 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift26 = DRIFT(true, 1.2431970232637468)
    ksext1 = KSEXT(true, 0.75, -0.6290818079014571) #len, k2
    drift27 = DRIFT(true, 0.1310500000000161)
    kquad16 = QUAD(true, 1.11, -0.08364335555329494)
    drift28 = DRIFT(true, 2.12143712586618)

    #ssbend7 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend7 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift29 = DRIFT(true, 1.2403871258662207)
    ksext2 = KSEXT(true, 0.75, 0.39909333141434805) #--- from here NaN
    drift30 = DRIFT(true, 0.1310500000000161)
    kquad17 = QUAD(true, 1.11, 0.08048071257602774)
    drift31 = DRIFT(true, 0.29525000000001)
    corrector1 = CORRECTOR(true, 0.5, 0.0, 0.0) #len, xkick, ykick
    drift32 = DRIFT(true, 1.32618712586617)

    #ssbend8 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend8 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift33 = DRIFT(true, 1.2403871258662207)
    ksext3 = KSEXT(true, 0.75, -0.6290818079014571)
    drift34 = DRIFT(true, 0.1310500000000161) ########### QUI STOP SIMU ########
    kquad18 = QUAD(true, 1.11, -0.08364335555329494)
    drift35 = DRIFT(true, 0.29525000000001)
    corrector2 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift36 = DRIFT(true, 1.32618712586617)
    
    #ssbend9 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend9 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift37 = DRIFT(true, 1.2403871258662207)
    ksext4 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens11 = SC_lens("sc_lens11", sx[11], sy[11], w, 0.1310500000000161)
    drift38 = DRIFT(true, 0.1310500000000161)
    sc_lens12 = SC_lens("sc_lens12", sx[12], sy[12], w, 16.198780251732444)
    kquad19 = QUAD(true, 1.11, 0.08048071257602774)
    drift39 = DRIFT(true, 0.29525000000001)
    corrector3 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift40 = DRIFT(true, 1.32618712586617)

    #ssbend10 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend10 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift41 = DRIFT(true, 1.2403871258662207)
    ksext5 = KSEXT(true, 0.75, -0.6290818079014571)
    drift42 = DRIFT(true, 0.1310500000000161)
    kquad20 = QUAD(true, 1.11, -0.08364335555329494)
    drift43 = DRIFT(true, 0.29525000000001)
    sc_lens13 = SC_lens("sc_lens13", sx[13], sy[13], w, 0.5)
    corrector4 = CORRECTOR(true, 0.5, 0.0, 0.0)
    sc_lens14 = SC_lens("sc_lens14", sx[14], sy[14], w, 16.11971737759859)
    drift44 = DRIFT(true, 1.32618712586617)

    #ssbend11 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend11 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift45 = DRIFT(true, 1.2403871258662207)
    ksext6 = KSEXT(true, 0.75, 0.39909333141434805)
    drift46 = DRIFT(true, 0.1310500000000161)
    kquad21 = QUAD(true, 1.11, 0.08048071257602774)
    drift47 = DRIFT(true, 0.29525000000001)
    corrector5 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift48 = DRIFT(true, 1.32618712586617)
    sc_lens15 = SC_lens("sc_lens15", sx[15], sy[15], w, 69.85516413279615)

    #ssbend12 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend12 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift49 = DRIFT(true, 1.2403871258662207)
    ksext7 = KSEXT(true, 0.75, -0.6290818079014571)
    drift50 = DRIFT(true, 0.1310500000000161)
    kquad22 = QUAD(true, 1.11, -0.08364335555329494)
    drift51 = DRIFT(true, 0.29525000000001)
    corrector6 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift52 = DRIFT(true, 1.32618712586617)
    
    #ssbend13 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend13 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift53 = DRIFT(true, 1.2403871258662775)
    ksext8 = KSEXT(true, 0.75, 0.39909333141434805)
    drift54 = DRIFT(true, 0.13104999999995925)
    kquad23 = QUAD(true, 1.11, 0.08048071257602774)
    drift55 = DRIFT(true, 0.29525000000001)
    corrector7 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift56 = DRIFT(true, 1.3261871258662268)

    #ssbend14 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend14 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift57 = DRIFT(true, 1.2403871258662775)
    ksext9 = KSEXT(true, 0.75, -0.6290818079014571)
    drift58 = DRIFT(true, 0.13104999999995925)
    kquad24 = QUAD(true, 1.11, -0.08364335555329494)

    drift59 = DRIFT(true, 0.29525000000001)
    corrector8 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift60 = DRIFT(true, 1.3261871258662268)

    #ssbend15 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend15 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift61 = DRIFT(true, 1.2403871258662775)
    ksext10 = KSEXT(true, 0.75, 0.39909333141434805)
    drift62 = DRIFT(true, 0.13104999999995925)
    kquad25 = QUAD(true, 1.11, 0.08048071257602774)
    drift63 = DRIFT(true, 0.29525000000001)
    corrector9 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift64 = DRIFT(true, 1.3261871258662268)

    #ssbend16 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend16 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift65 = DRIFT(true, 1.2403871258662775)
    sc_lens16 = SC_lens("sc_lens16", sx[16], sy[16], w, 29.587060503464954)
    ksext11 = KSEXT(true, 0.75, -0.6290818079014571)
    drift66 = DRIFT(true, 0.13104999999995925)
    kquad26 = QUAD(true, 1.11, -0.08364335555329494)
    drift67 = DRIFT(true, 0.29525000000001)
    corrector10 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift68 = DRIFT(true, 1.3261871258662268)

    #ssbend17 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend17 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift69 = DRIFT(true, 1.2403871258662775)
    ksext12 = KSEXT(true, 0.75, 0.39909333141434805)
    drift70 = DRIFT(true, 0.13104999999995925)
    kquad27 = QUAD(true, 1.11, 0.08048071257602774)
    drift71 = DRIFT(true, 0.29525000000001)
    corrector11 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift72 = DRIFT(true, 1.3261871258662268)

    #ssbend18 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend18 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift73 = DRIFT(true, 1.2403871258662775)
    sc_lens17 = SC_lens("sc_lens17", sx[17], sy[17], w, 0.75)
    ksext13 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens18 = SC_lens("sc_lens18", sx[18], sy[18], w, 0.13104999999995925)
    drift74 = DRIFT(true, 0.13104999999995925)
    sc_lens19 = SC_lens("sc_lens19", sx[19], sy[19], w, 73.08660125866243)
    kquad28 = QUAD(true, 1.11, -0.08364335555329494)
    drift75 = DRIFT(true, 0.29525000000001)
    corrector12 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift76 = DRIFT(true, 1.3261871258662268)

    #ssbend19 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend19 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift77 = DRIFT(true, 1.2403871258662775)
    ksext14 = KSEXT(true, 0.75, 0.39909333141434805)
    drift78 = DRIFT(true, 0.13104999999995925)
    kquad29 = QUAD(true, 1.11, 0.08048071257602774)
    drift79 = DRIFT(true, 0.29525000000001)
    corrector13 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift80 = DRIFT(true, 1.3261871258662268)

    #ssbend20 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend20 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift81 = DRIFT(true, 1.2403871258662775)
    ksext15 = KSEXT(true, 0.75, -0.6290818079014571)
    drift82 = DRIFT(true, 0.13104999999995925)
    kquad30 = QUAD(true, 1.11, -0.08364335555329494)
    drift83 = DRIFT(true, 2.121437125866237)

    #ssbend21 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend21 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift84 = DRIFT(true, 1.2403871258662775)
    ksext16 = KSEXT(true, 0.75, 0.39909333141434805)
    drift85 = DRIFT(true, 0.13104999999995925)
    kquad31 = QUAD(true, 1.11, 0.08048071257602774)
    drift86 = DRIFT(true, 2.121437125866237)

    #ssbend22 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend22 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift87 = DRIFT(true, 1.2403871258662775)
    ksext17 = KSEXT(true, 0.75, -0.6290818079014571)
    drift88 = DRIFT(true, 0.13104999999995925)
    kquad32 = QUAD(true, 1.11, -0.08364335555329494)
    drift89 = DRIFT(true, 2.121437125866237)

    #ssbend23 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend23 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift90 = DRIFT(true, 1.2403871258662775)
    sc_lens20 = SC_lens("sc_lens20", sx[20], sy[20], w, 0.75)
    ksext18 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens21 = SC_lens("sc_lens21", sx[21], sy[21], w, 0.13104999999995925)
    drift91 = DRIFT(true, 0.13104999999995925)
    sc_lens22 = SC_lens("sc_lens22", sx[22], sy[22], w, 1.1100000000000136)
    kquad33 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens23 = SC_lens("sc_lens23", sx[23], sy[23], w, 2.121437125866237)
    drift92 = DRIFT(true, 2.121437125866237)
    sc_lens24 = SC_lens("sc_lens24", sx[24], sy[24], w, 9.44065599999999)

    #ssbend24 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend24 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens25 = SC_lens("sc_lens25", sx[25], sy[25], w, 1.2403871258662775)
    drift93 = DRIFT(true, 1.2403871258662775)
    sc_lens26 = SC_lens("sc_lens26", sx[26], sy[26], w, 30.468110503464914)
    ksext19 = KSEXT(true, 0.75, -0.6290818079014571)
    drift94 = DRIFT(true, 0.13104999999995925)
    kquad34 = QUAD(true, 1.11, -0.08364335555329494)
    drift95 = DRIFT(true, 2.121437125866237)

    #ssbend25 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend25 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift96 = DRIFT(true, 1.2403871258662775)
    ksext20 = KSEXT(true, 0.75, 0.39909333141434805)
    drift97 = DRIFT(true, 0.13104999999995925)
    kquad35 = QUAD(true, 1.11, 0.08048071257602774)
    drift98 = DRIFT(true, 2.121437125866237)

    #ssbend26 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend26 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift99 = DRIFT(true, 1.2403871258662775)
    ksext21 = KSEXT(true, 0.75, -0.6290818079014571)
    drift100 = DRIFT(true, 0.13104999999995925)
    sc_lens27 = SC_lens("sc_lens27", sx[27], sy[27], w, 1.1100000000000136)
    kquad36 = QUAD(true, 1.11, -0.08364335555329494)

    sc_lens28 = SC_lens("sc_lens28", sx[28], sy[28], w, 60.353548948375305)
    drift101 = DRIFT(true, 2.121437125866237)

    #ssbend27 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend27 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift102 = DRIFT(true, 1.2403871258662775)
    ksext22 = KSEXT(true, 0.75, 0.39909333141434805)
    drift103 = DRIFT(true, 0.13104999999995925)
    kquad37 = QUAD(true, 1.11, 0.08048071257602774)
    drift104 = DRIFT(true, 2.121437125866237)

    #ssbend28 = SimpleSBEND(true, 9.440656, 0.038924026765774174) 
    sbend28 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift105 = DRIFT(true, 1.2403871258662775)
    ksext23 = KSEXT(true, 0.75, -0.6290818079014571)
    drift106 = DRIFT(true, 0.13104999999995925)
    kquad38 = QUAD(true, 1.11, -0.08364335555329494)
    drift107 = DRIFT(true, 2.1242470232642745)

    #ssbend29 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend29 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift108 = DRIFT(true, 2.9086249048253876)
    kquad39 = QUAD(true, 1.1, 0.031892799274564364)
    drift109 = DRIFT(true, 4.00862490482541)
    kquad40 = QUAD(true, 1.1, 0.06321814098675607)
    drift110 = DRIFT(true, 2.4086249048253876)

    #ssbend30 = SimpleSBEND(true, 9.440656, 0.03745458963)
    sbend30 = SBEND(true, 9.440656, 0.03745458963, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift111 = DRIFT(true, 1.813141923499984)
    kquad41 = QUAD(true, 1.1, -0.07412161569869379)
    drift112 = DRIFT(true, 1.813141923499927)
    sc_lens29 = SC_lens("sc_lens29", sx[29], sy[29], w, 37.27198394874972)

    #ssbend31 = SimpleSBEND(true, 2.949, 0.011022248537655212)
    sbend31 = SBEND(true, 2.949, 0.011022248537655212, 0.005511124268827606, 0.005511124268827606, (0.0, 0.0, 0.0, 0.0))
    drift113 = DRIFT(true, 2.448020151999799)
    kquad42 = QUAD(true, 1.1, -0.0006750397405645514)
    drift114 = DRIFT(true, 2.448020151999799)

    #ssbend32 = SimpleSBEND(true, 9.440656, 0.03879709293)
    sbend32 = SBEND(true, 9.440656, 0.03879709293, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift115 = DRIFT(true, 1.6862876447501094)
    kquad43 = QUAD(true, 1.1, 0.16425817236553306)
    drift116 = DRIFT(true, 16.1)
    sc_lens30 = SC_lens("sc_lens30", sx[30], sy[30], w, 1.1000000000000227)
    kquad44 = QUAD(true, 1.1, -0.01639386381088126)
    sc_lens31 = SC_lens("sc_lens31", sx[31], sy[31], w, 1.6862876447501094)
    drift117 = DRIFT(true, 1.6862876447501094)
    sc_lens32 = SC_lens("sc_lens32", sx[32], sy[32], w, 1.5)
    kquad45 = QUAD(true, 1.5, -0.11265786623022173)
    sc_lens33 = SC_lens("sc_lens33", sx[33], sy[33], w, 1.1857661100000314)
    drift118 = DRIFT(true, 1.1857661100000314)
    sc_lens34 = SC_lens("sc_lens34", sx[34], sy[34], w, 1.5)
    kquad46 = QUAD(true, 1.5, 0.10702121242488563)
    sc_lens35 = SC_lens("sc_lens35", sx[35], sy[35], w, 8.0)
    drift119 = DRIFT(true, 8.0)
    sc_lens36 = SC_lens("sc_lens36", sx[36], sy[36], w, 4.0)
    drift_crabcvt2 = DRIFT(true, 4.0)
    #crabcavity2 = CrabCavity(f=200.0e6, kick_strength= -0.0003876287347981857, strength_factors=SVector(4.0/3.0, -1.0/3.0), phi=0.0)
    sc_lens37 = SC_lens("sc_lens37", sx[37], sy[37], w, 8.0)
    drift120 = DRIFT(true, 8.0)
    sc_lens38 = SC_lens("sc_lens38", sx[38], sy[38], w, 1.5)
    kquad47 = QUAD(true, 1.5, 0.10054196528332839)
    sc_lens39 = SC_lens("sc_lens39", sx[39], sy[39], w, 1.1857661100000314)
    drift121 = DRIFT(true, 1.1857661100000314)
    sc_lens40 = SC_lens("sc_lens40", sx[40], sy[40], w, 1.5)
    kquad48 = QUAD(true, 1.5, -0.09060971382060284)
    sc_lens41 = SC_lens("sc_lens41", sx[41], sy[41], w, 1.1857661100000314)
    drift122 = DRIFT(true, 1.1857661100000314)
    sc_lens42 = SC_lens("sc_lens42", sx[42], sy[42], w, 3.7000000000000455)

    #ssbend33 = SimpleSBEND(true, 3.7, -0.017)
    sbend33 = SBEND(true, 3.7, -0.017, -0.0085, -0.0085, (0.0, 0.0, 0.0, 0.0))
    sc_lens43 = SC_lens("sc_lens43", sx[43], sy[43], w, 1.1857661100000314)
    drift123 = DRIFT(true, 1.1857661100000314)
    sc_lens44 = SC_lens("sc_lens44", sx[44], sy[44], w, 125.75119317324686)
    kquad49 = QUAD(true, 1.5, -0.14573491257755072)
    drift124 = DRIFT(true, 1.1857661100000314)
    kquad50 = QUAD(true, 1.5, 0.09888237063)
    drift125 = DRIFT(true, 4.0)
    kquad51 = QUAD(true, 1.5, 0.010086390305574485)
    drift126 = DRIFT(true, 1.0)

    #ssbend34 = SimpleSBEND(true, 3.0, 0.01)
    sbend34 = SBEND(true, 3.0, 0.01, 0.005, 0.005, (0.00014926346510707195, 0.0, 0.0, 0.0))
    drift127 = DRIFT(true, 13.001063490084562)
    translation2 = TRANSLATION(-7.94029646740232881e-02, 0.0)
    yrotation3 = YROTATION(0.00925223789800000071)

    #ssbend35 = SimpleSBEND(true, 4.8, -0.015)
    sbend35 = SBEND(true, 4.8, -0.015, -0.0075, -0.0075, (-0.00041448774577505093, 0.0, 0.0, 0.0))
    yrotation4 = YROTATION(-0.00925223789800000071)
    translation3 = TRANSLATION(3.50000000000000033e-02, 0.0)
    drift128 = DRIFT(true, 0.5000145253229675)
    translation4 = TRANSLATION(-1.95993612047596077e-02, 0.0)
    yrotation5 = YROTATION(0.00347914472500000013)
    kquad52 = QUAD(true, 2.4, 0.03352283848075319)
    yrotation6 = YROTATION(-0.00347914472500000013)
    translation5 = TRANSLATION(1.12494307099999993e-02, 0.0)
    drift129 = DRIFT(true, 0.5000210444734421)
    translation6 = TRANSLATION(-9.85196747905143361e-03, 0.0)
    yrotation7 = YROTATION(0.00402344111400000041)
    kquad53 = QUAD(true, 2.6, 0.0372361699)
    yrotation8 = YROTATION(-0.00402344111400000041)
    translation7 = TRANSLATION(-6.08951193600000009e-04, 0.0)
    drift130 = DRIFT(true, 1.0000149480931668)
    translation8 = TRANSLATION(2.30857655661412253e-03, 0.0)
    yrotation9 = YROTATION(-0.00368635198300000001)
    kquad54 = QUAD(true, 2.2, -0.04855262844)
    yrotation10 = YROTATION(0.00368635198300000001)
    translation9 = TRANSLATION(5.80137943799999972e-03, 0.0)
    drift131 = DRIFT(true, 0.5000153271050749)
    translation10 = TRANSLATION(5.38157212818304344e-03, 0.0)
    yrotation11 = YROTATION(-0.00391498719000000009)
    kquad55 = QUAD(true, 2.0, -0.06766538857)
    yrotation12 = YROTATION(0.00391498719000000009)
    translation11 = TRANSLATION(2.44838225000000012e-03, 0.0)
    drift132 = DRIFT(true, 0.5006143435414288)
    translation12 = TRANSLATION(1.91986815824442651e-02, 0.0)
    yrotation13 = YROTATION(-3.20000000000000007e-02)

    #ssbend36 = SimpleSBEND(true, 1.2, -0.006)
    sbend36 = SBEND(true, 1.2, -0.006, -0.003, -0.003, (0.0, 0.0, 0.0, 0.0))
    yrotation14 = YROTATION(3.20000000000000007e-02)
    translation13 = TRANSLATION(1.91967233700000017e-02, 0.0)
    drift133 = DRIFT(true, 3.7999999999999545)
    drift134 = DRIFT(true, 2.0)
    drift135 = DRIFT(true, 2.0)
    drift136 = DRIFT(true, 3.2999999999999545)
    kquad56 = QUAD(true, 1.8, -0.07764430921850678)
    drift137 = DRIFT(true, 0.5)
    kquad57 = QUAD(true, 1.4, -0.09120782005)
    drift138 = DRIFT(true, 1.5)
    kquad58 = QUAD(true, 4.5, 0.02845891824612449)
    drift139 = DRIFT(true, 18.0)
    kquad59 = QUAD(true, 1.5, 0.007192642992882727)
    drift140 = DRIFT(true, 0.5)
    drift141 = DRIFT(true, 8.0)
    drift_crabcvt3 = DRIFT(true, 4.0)
    #crabcavity3 = CrabCavity(f=200.0e6, kick_strength= -0.0003876287347981857, strength_factors=SVector(4.0/3.0, -1.0/3.0), phi=0.0)
    drift142 = DRIFT(true, 8.0)
    drift143 = DRIFT(true, 0.5)
    kquad60 = QUAD(true, 1.5, 0.09777356951217944)
    drift144 = DRIFT(true, 2.146524238999973)
    kquad61 = QUAD(true, 1.8, -0.09702430568683512)
    drift145 = DRIFT(true, 2.1685242389999075)

    #ssbend37 = SimpleSBEND(true, 9.440656, 0.03888054621)
    sbend37 = SBEND(true, 9.440656, 0.03888054621, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift146 = DRIFT(true, 2.5079789066264766)
    sc_lens45 = SC_lens("sc_lens45", sx[45], sy[45], w, 1.7999999999999545)
    kquad62 = QUAD(true, 1.8, 0.09346958785959181)
    sc_lens46 = SC_lens("sc_lens46", sx[46], sy[46], w, 16.87195781325329)
    drift147 = DRIFT(true, 16.871957813253267)
    sc_lens47 = SC_lens("sc_lens47", sx[47], sy[47], w, 38.68692769671679)
    kquad63 = QUAD(true, 1.1, -0.06068119269223554)
    drift148 = DRIFT(true, 2.5079789066264766)

    #ssbend38 = SimpleSBEND(true, 9.440656, 0.03617333923)
    sbend38 = SBEND(true, 9.440656, 0.03617333923, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift149 = DRIFT(true, 2.8955731975224808)
    kquad64 = QUAD(true, 1.1, 0.048232583080606704)
    drift150 = DRIFT(true, 17.647146395045276)
    kquad65 = QUAD(true, 1.1, -0.053096217194990955)
    drift151 = DRIFT(true, 2.8955731975224808)
    sc_lens48 = SC_lens("sc_lens48", sx[48], sy[48], w, 24.76206272640536)

    #ssbend39 = SimpleSBEND(true, 9.440656, 0.03222004565765377)
    sbend39 = SBEND(true, 9.440656, 0.03222004565765377, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift152 = DRIFT(true, 2.125420175999807)
    kquad66 = QUAD(true, 1.1, 0.08758992046002777)
    drift153 = DRIFT(true, 3.2034201759997813)
    kquad67 = QUAD(true, 1.1, -0.09702430568683512)
    drift154 = DRIFT(true, 1.6034201759998723)

    #ssbend40 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend40 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift155 = DRIFT(true, 2.129719338235873)
    kquad68 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens49 = SC_lens("sc_lens49", sx[49], sy[49], w, 0.13104999999995925)
    drift156 = DRIFT(true, 0.13104999999995925)
    sc_lens50 = SC_lens("sc_lens50", sx[50], sy[50], w, 13.292266299467428)
    ksext24 = KSEXT(true, 0.75, 0.39909333141434805)
    drift157 = DRIFT(true, 1.2579051497336877)

    #ssbend41 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend41 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift158 = DRIFT(true, 1.3437051497337507)
    corrector14 = CORRECTOR(true, 0.5, 0.0, 0.0)
    sc_lens51 = SC_lens("sc_lens51", sx[51], sy[51], w, 0.2952499999998963)
    drift159 = DRIFT(true, 0.2952499999998963)
    sc_lens52 = SC_lens("sc_lens52", sx[52], sy[52], w, 77.39178664707015)
    kquad69 = QUAD(true, 1.11, -0.08364335555329494)
    drift160 = DRIFT(true, 0.13104999999995925)
    ksext25 = KSEXT(true, 0.75, -0.6290818079014571)
    drift161 = DRIFT(true, 1.2579051497336877)

    #ssbend42 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend42 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift162 = DRIFT(true, 1.3437051497337507)
    corrector15 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift163 = DRIFT(true, 0.2952499999998963)
    kquad70 = QUAD(true, 1.11, 0.08048071257602774)
    drift164 = DRIFT(true, 0.13104999999995925)
    ksext26 = KSEXT(true, 0.75, 0.39909333141434805)
    drift165 = DRIFT(true, 1.2579051497336877)

    #ssbend43 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend43 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift166 = DRIFT(true, 1.3437051497337507)
    corrector16 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift167 = DRIFT(true, 0.2952499999998963)
    kquad71 = QUAD(true, 1.11, -0.08364335555329494)
    drift168 = DRIFT(true, 0.13104999999995925)
    ksext27 = KSEXT(true, 0.75, -0.6290818079014571)
    drift169 = DRIFT(true, 1.2579051497336877)

    #ssbend44 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend44 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift170 = DRIFT(true, 1.3437051497337507)
    corrector17 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift171 = DRIFT(true, 0.2952499999998963)
    kquad72 = QUAD(true, 1.11, 0.08048071257602774)
    drift172 = DRIFT(true, 0.13104999999995925)
    ksext28 = KSEXT(true, 0.75, 0.39909333141434805)
    drift173 = DRIFT(true, 1.2579051497336877)

    #ssbend45 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend45 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift174 = DRIFT(true, 1.3437051497337507)
    corrector18 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift175 = DRIFT(true, 0.2952499999998963)
    kquad73 = QUAD(true, 1.11, -0.08364335555329494)
    drift176 = DRIFT(true, 0.13104999999995925)
    ksext29 = KSEXT(true, 0.75, -0.6290818079014571)
    drift177 = DRIFT(true, 1.2579051497336877)

    #ssbend46 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend46 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift178 = DRIFT(true, 1.3437051497337507)
    corrector19 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift179 = DRIFT(true, 0.2952499999998963)
    kquad74 = QUAD(true, 1.11, 0.08048071257602774)
    drift180 = DRIFT(true, 0.13104999999995925)
    ksext30 = KSEXT(true, 0.75, 0.39909333141434805)
    drift181 = DRIFT(true, 1.2579051497336877)
    sc_lens53 = SC_lens("sc_lens53", sx[53], sy[53], w, 11.579611149733637)

    #ssbend47 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend47 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift182 = DRIFT(true, 1.3437051497337507)
    corrector20 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift183 = DRIFT(true, 0.2952499999998963)
    sc_lens54 = SC_lens("sc_lens54", sx[54], sy[54], w, 27.518177449200948)
    kquad75 = QUAD(true, 1.11, -0.08364335555329494)
    drift184 = DRIFT(true, 0.13104999999995925)
    ksext31 = KSEXT(true, 0.75, -0.6290818079014571)
    drift185 = DRIFT(true, 1.2579051497336877)

    #ssbend48 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend48 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift186 = DRIFT(true, 1.3437051497337507)
    corrector21 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift187 = DRIFT(true, 0.2952499999998963)
    kquad76 = QUAD(true, 1.11, 0.08048071257602774)
    drift188 = DRIFT(true, 0.13104999999995925)
    ksext32 = KSEXT(true, 0.75, 0.39909333141434805)
    drift189 = DRIFT(true, 1.2579051497336877)

    #ssbend49 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend49 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens55 = SC_lens("sc_lens55", sx[55], sy[55], w, 35.0450428984019)
    drift190 = DRIFT(true, 1.3437051497337507)
    corrector22 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift191 = DRIFT(true, 0.2952499999998963)
    kquad77 = QUAD(true, 1.11, -0.08364335555329494)
    drift192 = DRIFT(true, 0.13104999999995925)
    ksext33 = KSEXT(true, 0.75, -0.6290818079014571)
    drift193 = DRIFT(true, 1.2579051497336877)

    #ssbend50 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend50 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift194 = DRIFT(true, 1.3437051497337507)
    corrector23 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift195 = DRIFT(true, 0.2952499999998963)
    kquad78 = QUAD(true, 1.11, 0.08048071257602774)
    drift196 = DRIFT(true, 0.13104999999995925)
    ksext34 = KSEXT(true, 0.75, 0.39909333141434805)
    drift197 = DRIFT(true, 1.2579051497336877)

    #ssbend51 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend51 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift198 = DRIFT(true, 1.3437051497337507)
    corrector24 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift199 = DRIFT(true, 0.2952499999998963)
    kquad79 = QUAD(true, 1.11, -0.08364335555329494)
    drift200 = DRIFT(true, 0.13104999999995925)
    ksext35 = KSEXT(true, 0.75, -0.6290818079014571)
    drift201 = DRIFT(true, 1.2579051497336877)
    sc_lens56 = SC_lens("sc_lens56", sx[56], sy[56], w, 12.68961114973365)

    #ssbend52 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend52 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift202 = DRIFT(true, 1.3437051497337507)
    corrector25 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift203 = DRIFT(true, 0.2952499999998963)
    kquad80 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens57 = SC_lens("sc_lens57", sx[57], sy[57], w, 0.13104999999995925)
    drift204 = DRIFT(true, 0.13104999999995925)
    sc_lens58 = SC_lens("sc_lens58", sx[58], sy[58], w, 26.277127449200975)
    ksext36 = KSEXT(true, 0.75, 0.39909333141434805)
    drift205 = DRIFT(true, 1.2579051497336877)

    #ssbend53 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend53 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift206 = DRIFT(true, 1.3437051497337507)
    corrector26 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift207 = DRIFT(true, 0.2952499999998963)
    kquad81 = QUAD(true, 1.11, -0.08364335555329494)
    drift208 = DRIFT(true, 0.13104999999995925)
    ksext37 = KSEXT(true, 0.75, -0.6290818079014571)
    drift209 = DRIFT(true, 1.2579051497336877)

    #ssbend54 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend54 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens59 = SC_lens("sc_lens59", sx[59], sy[59], w, 3.2489551497336606)
    drift210 = DRIFT(true, 2.138955149733647)
    kquad82 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens60 = SC_lens("sc_lens60", sx[60], sy[60], w, 73.03283149733943)
    drift211 = DRIFT(true, 0.13104999999995925)
    ksext38 = KSEXT(true, 0.75, 0.39909333141434805)
    drift212 = DRIFT(true, 1.2579051497336877)


    #ssbend55 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend55 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift213 = DRIFT(true, 2.138955149733647)
    kquad83 = QUAD(true, 1.11, -0.08364335555329494)
    drift214 = DRIFT(true, 0.13104999999995925)
    ksext39 = KSEXT(true, 0.75, -0.6290818079014571)
    drift215 = DRIFT(true, 1.2579051497338014)

    #ssbend56 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend56 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift216 = DRIFT(true, 2.1389551497341017)
    kquad84 = QUAD(true, 1.11, 0.08048071257602774)
    drift217 = DRIFT(true, 0.13104999999995925)
    ksext40 = KSEXT(true, 0.75, 0.39909333141434805)
    drift218 = DRIFT(true, 1.2579051497341425)

    #ssbend57 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend57 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift219 = DRIFT(true, 2.1389551497341017)
    kquad85 = QUAD(true, 1.11, -0.08364335555329494)
    drift220 = DRIFT(true, 0.13104999999995925)
    ksext41 = KSEXT(true, 0.75, -0.6290818079014571)
    drift221 = DRIFT(true, 1.2579051497341425)

    #ssbend58 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend58 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift222 = DRIFT(true, 2.1389551497341017)
    kquad86 = QUAD(true, 1.11, 0.08048071257602774)
    drift223 = DRIFT(true, 0.13104999999995925)
    ksext42 = KSEXT(true, 0.75, 0.39909333141434805)
    drift224 = DRIFT(true, 1.2579051497341425)

    #ssbend59 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend59 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift225 = DRIFT(true, 2.1389551497341017)
    sc_lens61 = SC_lens("sc_lens61", sx[61], sy[61], w, 44.48569889840428)
    kquad87 = QUAD(true, 1.11, -0.08364335555329494)
    drift226 = DRIFT(true, 0.13104999999995925)
    ksext43 = KSEXT(true, 0.75, -0.6290818079014571)
    drift227 = DRIFT(true, 1.2579051497341425)

    #ssbend60 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend60 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift228 = DRIFT(true, 2.1389551497341017)
    kquad88 = QUAD(true, 1.11, 0.08048071257602774)
    drift229 = DRIFT(true, 0.13104999999995925)
    ksext44 = KSEXT(true, 0.75, 0.39909333141434805)
    drift230 = DRIFT(true, 1.2579051497341425)

    #ssbend61 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend61 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift231 = DRIFT(true, 2.1389551497341017)
    kquad89 = QUAD(true, 1.11, -0.08364335555329494)
    drift232 = DRIFT(true, 0.13104999999995925)
    ksext45 = KSEXT(true, 0.75, -0.6290818079014571)
    drift233 = DRIFT(true, 1.2579051497341425)

    #ssbend62 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend62 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift234 = DRIFT(true, 2.1389551497341017)
    sc_lens62 = SC_lens("sc_lens62", sx[62], sy[62], w, 1.1099999999999)
    kquad90 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens63 = SC_lens("sc_lens63", sx[63], sy[63], w, 0.13104999999995925)
    drift235 = DRIFT(true, 0.13104999999995925)
    sc_lens64 = SC_lens("sc_lens64", sx[64], sy[64], w, 0.75)
    ksext46 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens65 = SC_lens("sc_lens65", sx[65], sy[65], w, 1.2486693382356862)
    drift236 = DRIFT(true, 1.2486693382356862)
    sc_lens66 = SC_lens("sc_lens66", sx[66], sy[66], w, 2.9494268601699787)

    #ssbend63 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend63 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens67 = SC_lens("sc_lens67", sx[67], sy[67], w, 8.627373248265485)
    drift237 = DRIFT(true, 8.627373248265485)
    sc_lens68 = SC_lens("sc_lens68", sx[68], sy[68], w, 1.1099999999999)
    kquad91 = QUAD(true, 1.11, -0.07911855595309777)
    sc_lens69 = SC_lens("sc_lens69", sx[69], sy[69], w, 2.1389551497341017)
    drift238 = DRIFT(true, 2.1389551497341017)
    sc_lens70 = SC_lens("sc_lens70", sx[70], sy[70], w, 94.54095593461739)

    #ssbend64 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend64 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift239 = DRIFT(true, 2.1389551497341017)
    kquad92 = QUAD(true, 1.11, 0.07667711731989788)
    drift240 = DRIFT(true, 13.701175095700002)
    kquad93 = QUAD(true, 0.929744, -0.08892562201533814)
    drift241 = DRIFT(true, 2.1298473382353222)

    #ssbend65 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend65 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift242 = DRIFT(true, 8.627373248265485)
    kquad94 = QUAD(true, 1.11, 0.09117978411883382)
    drift243 = DRIFT(true, 0.13104999999995925)
    kquad95 = QUAD(true, 0.75, -0.006389820634304611)
    drift244 = DRIFT(true, 1.6270258592103346)

    #ssbend66 = SimpleSBEND(true, 8.698449375192075, 0.035863892964716426)
    sbend66 = SBEND(true, 8.698449375192075, 0.035863892964716426, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift245 = DRIFT(true, 2.508075908110186)
    kquad96 = QUAD(true, 1.11, -0.09117978411883382)
    drift246 = DRIFT(true, 0.13104999999995925)
    kquad97 = QUAD(true, 0.75, -0.00030909485194469355)
    drift247 = DRIFT(true, 5.137975499999811)
    kquad98 = QUAD(true, 1.811949, 0.09150512968949526)
    drift248 = DRIFT(true, 0.13007550000020274)
    kquad99 = QUAD(true, 0.75, -0.012585780072451865)
    drift249 = DRIFT(true, 27.6481271000005)

    #ssbend67 = SimpleSBEND(true, 1.22, 0.0)
    sbend67 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens71 = SC_lens("sc_lens71", sx[71], sy[71], w, 25.315645383025185)
    drift250 = DRIFT(true, 0.13970000000017535)
    
    #ssbend68 = SimpleSBEND(true, 1.22, 0.0)
    sbend68 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift251 = DRIFT(true, 0.13970000000017535)

    #ssbend69 = SimpleSBEND(true, 1.22, 0.0)
    sbend69 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift252 = DRIFT(true, 0.13970000000017535)

    #ssbend70 = SimpleSBEND(true, 1.22, 0.0)
    sbend70 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift253 = DRIFT(true, 0.13970000000017535)

    #ssbend71 = SimpleSBEND(true, 1.22, 0.0)
    sbend71 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift254 = DRIFT(true, 3.287838183024178)
    kquad100 = QUAD(true, 2.100484, -0.05524805829658597)
    drift255 = DRIFT(true, 1.8607395000003635)
    kquad101 = QUAD(true, 3.391633, 0.056023079966336646)
    drift256 = DRIFT(true, 1.676631499999985)
    kquad102 = QUAD(true, 1.44, -0.05822175644371885)
    drift257 = DRIFT(true, 0.9085191999997733)
    #cavity_591mhz = RFCA(name="cavity_591mhz", len=5.211, volt=15.8e6, freq=591155079.4074855, energy=275000000000.0, h=7560.0, lag=0.0)
    rfca1 = RFCA(true, 0.0, 5.211, 15.8e6, 5.911550794074855e8, 2.75e11, 7560.0, 0.0) #exact, philag, len, volt, freq, energy, h, lag
    sc_lens72 = SC_lens("sc_lens72", sx[72], sy[72], w, 2.0)
    drift258 = DRIFT(true, 2.0)
    sc_lens73 = SC_lens("sc_lens73", sx[73], sy[73], w, 49.10686493669459)

    #ssbend72 = SBEND(true, 6.000003375560012, -0.003674538709966136)
    sbend72 = SBEND(true, 6.000003375560012, -0.003674538709966136, -0.001837269354983068, -0.001837269354983068, (0.0, 0.0, 0.0, 0.0))
    drift259 = DRIFT(true, 22.47907448557453)

    #ssbend73 = SBEND(true, 6.000003375560012, -0.003674538709966136)
    sbend73 = SBEND(true, 6.000003375560012, -0.003674538709966136, -0.001837269354983068, -0.001837269354983068, (0.0, 0.0, 0.0, 0.0))
    drift260 = DRIFT(true, 8.119519200000013)
    kquad103 = QUAD(true, 1.44, -0.05822175644371885)
    drift261 = DRIFT(true, 1.676631499999985)
    kquad104 = QUAD(true, 3.391633, 0.056023079966336646)
    sc_lens74 = SC_lens("sc_lens74", sx[74], sy[74], w, 74.82901317380424)
    drift262 = DRIFT(true, 1.8607395000003635)
    kquad105 = QUAD(true, 2.100484, -0.05524805829658597)
    drift263 = DRIFT(true, 3.2880167600001187)

    #ssbend74 = SimpleSBEND(true, 1.22, 0.0)
    sbend74 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift264 = DRIFT(true, 0.13970000000017535)

    #ssbend75 = SimpleSBEND(true, 1.22, 0.0)
    sbend75 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift265 = DRIFT(true, 0.13970000000017535)

    #ssbend76 = SimpleSBEND(true, 1.22, 0.0)
    sbend76 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift266 = DRIFT(true, 0.13970000000017535)

    #ssbend77 = SimpleSBEND(true, 1.22, 0.0)
    sbend77 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift267 = DRIFT(true, 0.13970000000017535)

    #ssbend78 = SimpleSBEND(true, 1.22, 0.0)
    sbend78 = SBEND(true, 1.22, 0.0, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift268 = DRIFT(true, 27.64794852302521)
    kquad106 = QUAD(true, 0.75, -0.012585780072451865)
    drift269 = DRIFT(true, 0.13007550000020274)
    kquad107 = QUAD(true, 1.811949, 0.09150512968949526)
    drift270 = DRIFT(true, 5.137975499999811)
    kquad108 = QUAD(true, 0.75, -0.00030909485194469355)
    drift271 = DRIFT(true, 0.13104999999995925)
    kquad109 = QUAD(true, 1.11, -0.09117978411883382)
    drift272 = DRIFT(true, 2.508075908110186)

    #ssbend79 = SimpleSBEND(true, 8.698449375192075, 0.035863892964716426)
    sbend79 = SBEND(true, 8.698449375192075, 0.035863892964716426, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift273 = DRIFT(true, 1.6270258592103346)
    kquad110 = QUAD(true, 0.75, -0.006389820634304611)
    drift274 = DRIFT(true, 0.13104999999995925)
    kquad111 = QUAD(true, 1.11, 0.09117978411883382)
    drift275 = DRIFT(true, 8.627373248265485)
    sc_lens75 = SC_lens("sc_lens75", sx[75], sy[75], w, 48.47422904024438)

    #ssbend80 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend80 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift276 = DRIFT(true, 2.1298473382353222)
    kquad112 = QUAD(true, 0.929744, -0.08892562201533814)
    drift277 = DRIFT(true, 13.70117509569991)
    kquad113 = QUAD(true, 1.11, 0.07667711731989788)
    drift278 = DRIFT(true, 2.1389551497341017)

    #ssbend81 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend81 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift279 = DRIFT(true, 2.1389551497341017)
    kquad114 = QUAD(true, 1.11, -0.07911855595309777)
    drift280 = DRIFT(true, 8.627373248265485)

    #ssbend82 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend82 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift281 = DRIFT(true, 1.2486693382356862)
    sc_lens76 = SC_lens("sc_lens76", sx[76], sy[76], w, 0.75)
    ksext47 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens77 = SC_lens("sc_lens77", sx[77], sy[77], w, 0.13104999999995925)
    drift282 = DRIFT(true, 0.13104999999995925)
    sc_lens78 = SC_lens("sc_lens78", sx[78], sy[78], w, 1.1099999999999)
    kquad115 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens79 = SC_lens("sc_lens79", sx[79], sy[79], w, 26.408177449202185)
    drift283 = DRIFT(true, 2.1389551497341017)

    #ssbend83 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend83 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift284 = DRIFT(true, 1.2579051497341425)
    ksext48 = KSEXT(true, 0.75, -0.6290818079014571)
    drift285 = DRIFT(true, 0.13104999999995925)
    kquad116 = QUAD(true, 1.11, -0.08364335555329494)
    drift286 = DRIFT(true, 2.1389551497341017)

    #ssbend84 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend84 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens80 = SC_lens("sc_lens80", sx[80], sy[80], w, 47.73465404813828)
    drift287 = DRIFT(true, 1.2579051497341425)
    ksext49 = KSEXT(true, 0.75, 0.39909333141434805)
    drift288 = DRIFT(true, 0.13104999999995925)
    kquad117 = QUAD(true, 1.11, 0.08048071257602774)
    drift289 = DRIFT(true, 2.1389551497341017)

    #ssbend85 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend85 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift290 = DRIFT(true, 1.2579051497341425)
    ksext50 = KSEXT(true, 0.75, -0.6290818079014571)
    drift291 = DRIFT(true, 0.13104999999995925)
    kquad118 = QUAD(true, 1.11, -0.08364335555329494)
    drift292 = DRIFT(true, 2.1389551497341017)

    #ssbend86 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend86 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift293 = DRIFT(true, 1.2579051497341425)
    ksext51 = KSEXT(true, 0.75, 0.39909333141434805)
    drift294 = DRIFT(true, 0.13104999999995925)
    kquad119 = QUAD(true, 1.11, 0.08048071257602774)
    drift295 = DRIFT(true, 2.1389551497341017)

    #ssbend87 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend87 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift296 = DRIFT(true, 1.2579051497341425)
    ksext52 = KSEXT(true, 0.75, -0.6290818079014571)
    drift297 = DRIFT(true, 0.13104999999995925)
    kquad120 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens81 = SC_lens("sc_lens81", sx[81], sy[81], w, 28.416082598936327)
    drift298 = DRIFT(true, 2.1389551497341017)

    #ssbend88 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend88 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift299 = DRIFT(true, 1.2579051497341425)
    ksext53 = KSEXT(true, 0.75, 0.39909333141434805)
    drift300 = DRIFT(true, 0.13104999999995925)
    kquad121 = QUAD(true, 1.11, 0.08048071257602774)
    drift301 = DRIFT(true, 2.1389551497341017)

    #ssbend89 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend89 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift302 = DRIFT(true, 1.2579051497341425)
    ksext54 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens82 = SC_lens("sc_lens82", sx[82], sy[82], w, 0.13104999999995925)
    drift303 = DRIFT(true, 0.13104999999995925)
    sc_lens83 = SC_lens("sc_lens83", sx[83], sy[83], w, 1.1099999999999)
    kquad122 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens84 = SC_lens("sc_lens84", sx[84], sy[84], w, 13.718566299468193)
    drift304 = DRIFT(true, 2.1389551497341017)

    #ssbend90 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend90 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift305 = DRIFT(true, 1.2579051497341425)
    ksext55 = KSEXT(true, 0.75, 0.39909333141434805)
    drift306 = DRIFT(true, 0.13104999999995925)
    sc_lens85 = SC_lens("sc_lens85", sx[85], sy[85], w, 42.34674374867018)
    kquad123 = QUAD(true, 1.11, 0.08048071257602774)
    drift307 = DRIFT(true, 2.1389551497341017)

    #ssbend91 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend91 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift308 = DRIFT(true, 1.2579051497341425)
    ksext56 = KSEXT(true, 0.75, -0.6290818079014571)
    drift309 = DRIFT(true, 0.13104999999995925)
    kquad124 = QUAD(true, 1.11, -0.08364335555329494)
    drift310 = DRIFT(true, 0.2952500000001237)
    corrector27 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift311 = DRIFT(true, 1.343705149733978)

    #ssbend92 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend92 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift312 = DRIFT(true, 1.2579051497341425)
    ksext57 = KSEXT(true, 0.75, 0.39909333141434805)
    drift313 = DRIFT(true, 0.13104999999995925)
    kquad125 = QUAD(true, 1.11, 0.08048071257602774)
    drift314 = DRIFT(true, 0.2952500000001237)
    corrector28 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift315 = DRIFT(true, 1.343705149733978)

    #ssbend93 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend93 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens86 = SC_lens("sc_lens86", sx[86], sy[86], w, 20.216476598936197)
    drift316 = DRIFT(true, 1.2579051497341425)
    ksext58 = KSEXT(true, 0.75, -0.6290818079014571)
    drift317 = DRIFT(true, 0.13104999999995925)
    kquad126 = QUAD(true, 1.11, -0.08364335555329494)
    drift318 = DRIFT(true, 0.2952500000001237)
    corrector29 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift319 = DRIFT(true, 1.343705149733978)

    #ssbend94 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend94 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift320 = DRIFT(true, 1.2579051497341425)
    ksext59 = KSEXT(true, 0.75, 0.39909333141434805)
    drift321 = DRIFT(true, 0.13104999999995925)
    kquad127 = QUAD(true, 1.11, 0.08048071257602774)
    drift322 = DRIFT(true, 0.2952500000001237)
    corrector30 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift323 = DRIFT(true, 1.343705149733978)
    sc_lens87 = SC_lens("sc_lens87", sx[87], sy[87], w, 39.09778859893618)

    #ssbend95 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend95 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift324 = DRIFT(true, 1.2579051497341425)
    ksext60 = KSEXT(true, 0.75, -0.6290818079014571)
    drift325 = DRIFT(true, 0.13104999999995925)
    kquad128 = QUAD(true, 1.11, -0.08364335555329494)
    drift326 = DRIFT(true, 0.2952500000001237)
    corrector31 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift327 = DRIFT(true, 1.343705149733978)

    #ssbend96 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend96 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift328 = DRIFT(true, 1.2579051497341425)
    ksext61 = KSEXT(true, 0.75, 0.39909333141434805)
    drift329 = DRIFT(true, 0.13104999999995925)
    kquad129 = QUAD(true, 1.11, 0.08048071257602774)
    drift330 = DRIFT(true, 0.2952500000001237)
    corrector32 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift331 = DRIFT(true, 1.343705149733978)

    #ssbend97 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend97 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens88 = SC_lens("sc_lens88", sx[88], sy[88], w, 1.2579051497341425)
    drift332 = DRIFT(true, 1.2579051497341425)
    sc_lens89 = SC_lens("sc_lens89", sx[89], sy[89], w, 0.75)
    ksext62 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens90 = SC_lens("sc_lens90", sx[90], sy[90], w, 0.13104999999995925)
    drift333 = DRIFT(true, 0.13104999999995925)
    sc_lens91 = SC_lens("sc_lens91", sx[91], sy[91], w, 1.1099999999999)
    kquad130 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens92 = SC_lens("sc_lens92", sx[92], sy[92], w, 0.2952500000001237)
    drift334 = DRIFT(true, 0.2952500000001237)
    sc_lens93 = SC_lens("sc_lens93", sx[93], sy[93], w, 30.157132598936187)
    corrector33 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift335 = DRIFT(true, 1.343705149733978)

    #ssbend98 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend98 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift336 = DRIFT(true, 1.2579051497341425)
    ksext63 = KSEXT(true, 0.75, 0.39909333141434805)
    drift337 = DRIFT(true, 0.13104999999995925)
    kquad131 = QUAD(true, 1.11, 0.08048071257602774)
    drift338 = DRIFT(true, 0.2952500000001237)
    corrector34 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift339 = DRIFT(true, 1.343705149733978)

    #ssbend99 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend99 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift340 = DRIFT(true, 1.2579051497341425)
    ksext64 = KSEXT(true, 0.75, -0.6290818079014571)
    drift341 = DRIFT(true, 0.13104999999995925)
    kquad132 = QUAD(true, 1.11, -0.08364335555329494)
    drift342 = DRIFT(true, 0.2952500000001237)
    corrector35 = CORRECTOR(true, 0.5, 0.0, -0.0)
    sc_lens94 = SC_lens("sc_lens94", sx[94], sy[94], w, 1.343705149733978)
    drift343 = DRIFT(true, 1.343705149733978)
    sc_lens95 = SC_lens("sc_lens95", sx[95], sy[95], w, 10.698561149734132)

    #ssbend100 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend100 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift344 = DRIFT(true, 1.2579051497341425)
    sc_lens96 = SC_lens("sc_lens96", sx[96], sy[96], w, 0.75)
    ksext65 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens97 = SC_lens("sc_lens97", sx[97], sy[97], w, 0.13104999999995925)
    drift345 = DRIFT(true, 0.13104999999995925)
    sc_lens98 = SC_lens("sc_lens98", sx[98], sy[98], w, 103.77052603971129)
    kquad133 = QUAD(true, 1.11, 0.08048071257602774)
    drift346 = DRIFT(true, 0.2952500000001237)
    corrector36 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift347 = DRIFT(true, 1.343705149733978)

    #ssbend101 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend101 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift348 = DRIFT(true, 1.2579051497341425)
    ksext66 = KSEXT(true, 0.75, -0.6290818079014571)
    drift349 = DRIFT(true, 0.13104999999995925)
    kquad134 = QUAD(true, 1.11, -0.08364335555329494)
    drift350 = DRIFT(true, 0.2952500000001237)
    corrector37 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift351 = DRIFT(true, 1.343705149733978)

    #ssbend102 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend102 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift352 = DRIFT(true, 1.2579051497341425)
    ksext67 = KSEXT(true, 0.75, 0.39909333141434805)
    drift353 = DRIFT(true, 0.13104999999995925)
    kquad135 = QUAD(true, 1.11, 0.08048071257602774)
    drift354 = DRIFT(true, 0.2952500000001237)
    corrector38 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift355 = DRIFT(true, 1.343705149733978)

    #ssbend103 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend103 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift356 = DRIFT(true, 1.2579051497341425)
    ksext68 = KSEXT(true, 0.75, -0.6290818079014571)
    drift357 = DRIFT(true, 0.13104999999995925)
    kquad136 = QUAD(true, 1.11, -0.08364335555329494)
    drift358 = DRIFT(true, 0.2952500000001237)
    corrector39 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift359 = DRIFT(true, 1.343705149733978)

    #ssbend104= SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend104 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift360 = DRIFT(true, 1.2579051497341425)
    ksext69 = KSEXT(true, 0.75, 0.39909333141434805)
    drift361 = DRIFT(true, 0.13104999999995925)
    kquad137 = QUAD(true, 1.11, 0.08048071257602774)
    drift362 = DRIFT(true, 2.1297193382356454)

    #ssbend105 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend105 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift363 = DRIFT(true, 7.746323248265526)
    ksext70 = KSEXT(true, 0.75, -0.6290818079014571)
    drift364 = DRIFT(true, 0.13104999999995925)
    kquad138 = QUAD(true, 1.11, -0.08049896111799063)
    drift365 = DRIFT(true, 2.1389551497341017)

    #ssbend106= SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend106 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift366 = DRIFT(true, 2.1389551497341017)
    kquad139 = QUAD(true, 1.11, 0.07952238566471066)
    drift367 = DRIFT(true, 13.701175095700002)
    sc_lens99 = SC_lens("sc_lens99", sx[99], sy[99], w, 0.9297440000000279)
    kquad140 = QUAD(true, 0.929744, -0.08736055902386013)
    sc_lens100 = SC_lens("sc_lens100", sx[100], sy[100], w, 26.023172681072992)
    drift368 = DRIFT(true, 2.1298473382353222)

    #ssbend107 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend107 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift369 = DRIFT(true, 8.627373248265485)
    kquad141 = QUAD(true, 1.11, 0.08961372028016185)
    drift370 = DRIFT(true, 0.13104999999995925)
    kquad142 = QUAD(true, 0.75, 0.023124629567031638)
    drift371 = DRIFT(true, 1.6270258592103346)

    #ssbend108 = SimpleSBEND(true, 8.698449375192075, 0.035863892964716426)
    sbend108 = SBEND(true, 8.698449375192075, 0.035863892964716426, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    #sc_lens101 = SC_lens("sc_lens101", sx[101], sy[101], w, 52.024375191134595)
    drift372 = DRIFT(true, 2.508075908110186)
    kquad143 = QUAD(true, 1.11, -0.08961372028016185)
    drift373 = DRIFT(true, 0.13104999999995925)
    kquad144 = QUAD(true, 0.75, -0.016089312473386432)
    drift374 = DRIFT(true, 5.137975499999811)
    kquad145 = QUAD(true, 1.811949, 0.08993347785850449)
    drift375 = DRIFT(true, 0.13007550000020274)
    kquad146 = QUAD(true, 0.75, -0.009171569727420559)
    drift376 = DRIFT(true, 37.59476528302457)
    kquad147 = QUAD(true, 2.100484, -0.05485242582382659)
    sc_lens102 = SC_lens("sc_lens102", sx[102], sy[102], w, 114.98311754596989)
    drift377 = DRIFT(true, 1.8607395000003635)
    kquad148 = QUAD(true, 3.391633, 0.05621963315561761)
    drift378 = DRIFT(true, 1.676631499999985)
    kquad149 = QUAD(true, 1.44, -0.05706628739309596)
    drift379 = DRIFT(true, 2.0)

    #ssbend109 = SimpleSBEND(true, 6.000008532300472, 0.005842017452824684)
    sbend109 = SBEND(true, 6.000008532300472, 0.005842017452824684, 0.002921008726412342, 0.002921008726412342, (0.0, 0.0, 0.0, 0.0))
    drift380 = DRIFT(true, 34.719843198343824)

    #ssbend110 = SimpleSBEND(true, 6.000008532300472, -0.005842017452824684)
    sbend110 = SBEND(true, 6.000008532300472, -0.005842017452824684, -0.002921008726412342, -0.002921008726412342, (0.0, 0.0, 0.0, 0.0))
    drift381 = DRIFT(true, 2.0)
    kquad150 = QUAD(true, 1.44, 0.055778910124163486)
    drift382 = DRIFT(true, 1.676631499999985)
    kquad151 = QUAD(true, 3.391633, -0.05493732596646653)
    drift383 = DRIFT(true, 1.8607395000003635)
    kquad152 = QUAD(true, 2.100484, 0.05424921787784084)
    drift384 = DRIFT(true, 37.59476528302457)
    kquad153 = QUAD(true, 0.75, 0.03462226952510231)
    drift385 = DRIFT(true, 0.13007550000020274)
    kquad154 = QUAD(true, 1.811949, -0.08993347785850449)
    drift386 = DRIFT(true, 5.137975499999811)
    sc_lens103 = SC_lens("sc_lens103", sx[103], sy[103], w, 0.75)
    kquad155 = QUAD(true, 0.75, 0.003959246604291099)
    sc_lens104 = SC_lens("sc_lens104", sx[104], sy[104], w, 0.13104999999995925)
    drift387 = DRIFT(true, 0.13104999999995925)
    sc_lens105 = SC_lens("sc_lens105", sx[105], sy[105], w, 44.23271384726081)
    kquad156 = QUAD(true, 1.11, 0.08961372028016185)
    drift388 = DRIFT(true, 3.3850460027024383)

    #ssbend111 = SimpleSBEND(true, 6.915999880527922, 0.028514815544784158)
    sbend111 = SBEND(true, 6.915999880527922, 0.028514815544784158, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift389 = DRIFT(true, 2.503996051602826)
    kquad157 = QUAD(true, 0.75, -0.0023796899537632554)
    drift390 = DRIFT(true, 0.13104999999995925)
    kquad158 = QUAD(true, 1.11, -0.08961372028016185)
    drift391 = DRIFT(true, 8.621900933294)

    #ssbend112 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend112 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift392 = DRIFT(true, 2.1243750232638376)
    kquad159 = QUAD(true, 0.929744, 0.08736055902386013)
    drift393 = DRIFT(true, 13.70117509569991)
    sc_lens106 = SC_lens("sc_lens106", sx[106], sy[106], w, 16.034580251733132)
    kquad160 = QUAD(true, 1.11, -0.08049896111799063)
    drift394 = DRIFT(true, 2.1214371258663505)

    #ssbend113 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend113 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift395 = DRIFT(true, 2.121437125866578)
    kquad161 = QUAD(true, 1.11, 0.07952238566471066)
    drift396 = DRIFT(true, 0.13104999999995925)
    sc_lens107 = SC_lens("sc_lens107", sx[107], sy[107], w, 0.75)
    ksext71 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens108 = SC_lens("sc_lens108", sx[108], sy[108], w, 55.07367844606051)
    drift397 = DRIFT(true, 7.740850933294496)

    #ssbend114 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend114 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift398 = DRIFT(true, 2.1242470232646156)
    kquad162 = QUAD(true, 1.11, -0.08364335555329494)
    drift399 = DRIFT(true, 0.13104999999995925)
    ksext72 = KSEXT(true, 0.75, -0.6290818079014571)
    drift400 = DRIFT(true, 1.240387125865709)

    #ssbend115 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend115 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift401 = DRIFT(true, 2.121437125866578)
    kquad163 = QUAD(true, 1.11, 0.08048071257602774)
    drift402 = DRIFT(true, 0.13104999999995925)
    ksext73 = KSEXT(true, 0.75, 0.39909333141434805)
    drift403 = DRIFT(true, 1.240387125865709)

    #ssbend116 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend116 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift404 = DRIFT(true, 2.121437125866578)
    kquad164 = QUAD(true, 1.11, -0.08364335555329494)
    drift405 = DRIFT(true, 0.13104999999995925)
    ksext74 = KSEXT(true, 0.75, -0.6290818079014571)
    drift406 = DRIFT(true, 1.240387125865709)

    #ssbend117 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend117 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens109 = SC_lens("sc_lens109", sx[109], sy[109], w, 4.112487125866664)
    drift407 = DRIFT(true, 2.121437125866578)
    kquad165 = QUAD(true, 1.11, 0.08048071257602774)
    drift408 = DRIFT(true, 0.13104999999995925)
    ksext75 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens110 = SC_lens("sc_lens110", sx[110], sy[110], w, 1.240387125865709)
    drift409 = DRIFT(true, 1.240387125865709)
    sc_lens111 = SC_lens("sc_lens111", sx[111], sy[111], w, 73.96765125866295)

    #ssbend118 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend118 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift410 = DRIFT(true, 2.121437125866578)
    kquad166 = QUAD(true, 1.11, -0.08364335555329494)
    drift411 = DRIFT(true, 0.13104999999995925)
    ksext76 = KSEXT(true, 0.75, -0.6290818079014571)
    drift412 = DRIFT(true, 1.240387125865709)

    #ssbend119 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend119 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift413 = DRIFT(true, 2.121437125866578)
    kquad167 = QUAD(true, 1.11, 0.08048071257602774)
    drift414 = DRIFT(true, 0.13104999999995925)
    ksext77 = KSEXT(true, 0.75, 0.39909333141434805)
    drift415 = DRIFT(true, 1.240387125865709)

    #ssbend120 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend120 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift416 = DRIFT(true, 2.121437125866578)
    kquad168 = QUAD(true, 1.11, -0.08364335555329494)
    drift417 = DRIFT(true, 0.13104999999995925)
    ksext78 = KSEXT(true, 0.75, -0.6290818079014571)
    drift418 = DRIFT(true, 1.240387125865709)

    #ssbend121 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend121 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift419 = DRIFT(true, 2.121437125866578)
    kquad169 = QUAD(true, 1.11, 0.08048071257602774)
    drift420 = DRIFT(true, 0.13104999999995925)
    ksext79 = KSEXT(true, 0.75, 0.39909333141434805)
    drift421 = DRIFT(true, 1.240387125865709)

    #ssbend122 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend122 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift422 = DRIFT(true, 2.121437125866578)
    kquad170 = QUAD(true, 1.11, -0.08364335555329494)
    drift423 = DRIFT(true, 0.13104999999995925)
    ksext80 = KSEXT(true, 0.75, -0.6290818079014571)
    drift424 = DRIFT(true, 1.240387125865709)
    sc_lens112 = SC_lens("sc_lens112", sx[112], sy[112], w, 39.0277165034654)

    #ssbend123 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend123 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift425 = DRIFT(true, 1.3261871258664542)
    corrector40 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift426 = DRIFT(true, 0.2952500000001237)
    kquad171 = QUAD(true, 1.11, 0.08048071257602774)
    drift427 = DRIFT(true, 0.13104999999995925)
    ksext81 = KSEXT(true, 0.75, 0.39909333141434805)
    drift428 = DRIFT(true, 1.240387125865709)

    #ssbend124= SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend124 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift429 = DRIFT(true, 1.3261871258664542)
    corrector41 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift430 = DRIFT(true, 0.2952500000001237)
    kquad172 = QUAD(true, 1.11, -0.08364335555329494)
    drift431 = DRIFT(true, 0.13104999999995925)
    ksext82 = KSEXT(true, 0.75, -0.6290818079014571)
    drift432 = DRIFT(true, 1.240387125865709)

    #ssbend125 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend125 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens113 = SC_lens("sc_lens113", sx[113], sy[113], w, 1.3261871258664542)
    drift433 = DRIFT(true, 1.3261871258664542)
    sc_lens114 = SC_lens("sc_lens114", sx[114], sy[114], w, 0.5)
    corrector42 = CORRECTOR(true, 0.5, -0.0, 0.0)
    sc_lens115 = SC_lens("sc_lens115", sx[115], sy[115], w, 0.2952500000001237)
    drift434 = DRIFT(true, 0.2952500000001237)
    sc_lens116 = SC_lens("sc_lens116", sx[116], sy[116], w, 1.1100000000001273)
    kquad173 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens117 = SC_lens("sc_lens117", sx[117], sy[117], w, 0.13104999999995925)
    drift435 = DRIFT(true, 0.13104999999995925)
    sc_lens118 = SC_lens("sc_lens118", sx[118], sy[118], w, 73.836601258663)
    ksext83 = KSEXT(true, 0.75, 0.39909333141434805)
    drift436 = DRIFT(true, 1.240387125865709)

    #ssbend126 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend126 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift437 = DRIFT(true, 1.3261871258664542)
    corrector43 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift438 = DRIFT(true, 0.2952500000001237)
    kquad174 = QUAD(true, 1.11, -0.08364335555329494)
    drift439 = DRIFT(true, 0.13104999999995925)
    ksext84 = KSEXT(true, 0.75, -0.6290818079014571)
    drift440 = DRIFT(true, 1.240387125865709)

    #ssbend127 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend127 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift441 = DRIFT(true, 1.3261871258664542)
    corrector44 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift442 = DRIFT(true, 0.2952500000001237)
    kquad175 = QUAD(true, 1.11, 0.08048071257602774)
    drift443 = DRIFT(true, 0.13104999999995925)
    ksext85 = KSEXT(true, 0.75, 0.39909333141434805)
    drift444 = DRIFT(true, 1.240387125865709)

    #ssbend128 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend128 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift445 = DRIFT(true, 1.3261871258664542)
    corrector45 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift446 = DRIFT(true, 0.2952500000001237)
    kquad176 = QUAD(true, 1.11, -0.08364335555329494)
    drift447 = DRIFT(true, 0.13104999999995925)
    ksext86 = KSEXT(true, 0.75, -0.6290818079014571)
    drift448 = DRIFT(true, 1.240387125865709)

    #ssbend129 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend129 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift449 = DRIFT(true, 1.3261871258664542)
    corrector46 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift450 = DRIFT(true, 0.2952500000001237)
    kquad177 = QUAD(true, 1.11, 0.08048071257602774)
    drift451 = DRIFT(true, 0.13104999999995925)
    ksext87 = KSEXT(true, 0.75, 0.39909333141434805)
    drift452 = DRIFT(true, 1.240387125865709)

    #ssbend130 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend130 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift453 = DRIFT(true, 1.3261871258664542)
    corrector47 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift454 = DRIFT(true, 0.2952500000001237)
    kquad178 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens119 = SC_lens("sc_lens119", sx[119], sy[119], w, 0.13104999999995925)
    drift455 = DRIFT(true, 0.13104999999995925)
    sc_lens120 = SC_lens("sc_lens120", sx[120], sy[120], w, 117.11923657885836)
    ksext88 = KSEXT(true, 0.75, -0.6290818079014571)
    drift456 = DRIFT(true, 1.240387125865709)

    #ssbend131 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend131 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift457 = DRIFT(true, 1.3261871258664542)
    corrector48 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift458 = DRIFT(true, 0.2952500000001237)
    kquad179 = QUAD(true, 1.11, 0.08048071257602774)
    drift459 = DRIFT(true, 0.13104999999995925)
    ksext89 = KSEXT(true, 0.75, 0.39909333141434805)
    drift460 = DRIFT(true, 1.240387125865709)

    #ssbend132 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend132 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift461 = DRIFT(true, 1.3261871258664542)
    corrector49 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift462 = DRIFT(true, 0.2952500000001237)
    kquad180 = QUAD(true, 1.11, -0.08364335555329494)
    drift463 = DRIFT(true, 0.13104999999995925)
    ksext90 = KSEXT(true, 0.75, -0.6290818079014571)
    drift464 = DRIFT(true, 1.240387125865709)

    #ssbend133 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend133 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift465 = DRIFT(true, 1.3261871258664542)
    corrector50 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift466 = DRIFT(true, 0.2952500000001237)
    kquad181 = QUAD(true, 1.11, 0.08048071257602774)
    drift467 = DRIFT(true, 0.13104999999995925)
    ksext91 = KSEXT(true, 0.75, 0.39909333141434805)
    drift468 = DRIFT(true, 1.240387125865709)

    #ssbend134 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend134 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift469 = DRIFT(true, 1.3261871258664542)
    corrector51 = CORRECTOR(true, 0.5, 0.0, -0.0)
    drift470 = DRIFT(true, 0.2952500000001237)
    kquad182 = QUAD(true, 1.11, -0.08364335555329494)
    drift471 = DRIFT(true, 0.13104999999995925)
    ksext92 = KSEXT(true, 0.75, -0.6290818079014571)
    drift472 = DRIFT(true, 1.240387125865709)

    #ssbend135 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend135 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift473 = DRIFT(true, 1.3261871258664542)
    corrector52 = CORRECTOR(true, 0.5, -0.0, 0.0)
    drift474 = DRIFT(true, 0.2952500000001237)
    kquad183 = QUAD(true, 1.11, 0.08048071257602774)
    drift475 = DRIFT(true, 0.13104999999995925)
    ksext93 = KSEXT(true, 0.75, 0.39909333141434805)
    drift476 = DRIFT(true, 1.240387125865709)

    #ssbend136 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend136 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift477 = DRIFT(true, 2.121437125866578)
    kquad184 = QUAD(true, 1.11, -0.08364335555329494)
    drift478 = DRIFT(true, 0.13104999999995925)
    ksext94 = KSEXT(true, 0.75, -0.6290818079014571)
    drift479 = DRIFT(true, 1.2431970232646563)

    #ssbend137 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend137 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift480 = DRIFT(true, 8.621900933294455)
    kquad185 = QUAD(true, 1.11, 0.04618735786934114)
    drift481 = DRIFT(true, 2.121437125866578)

    #ssbend138 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend138 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift482 = DRIFT(true, 2.121437125866578)
    sc_lens121 = SC_lens("sc_lens121", sx[121], sy[121], w, 1.1100000000001273)
    kquad186 = QUAD(true, 1.11, 0.014042704606404404)
    sc_lens122 = SC_lens("sc_lens122", sx[122], sy[122], w, 83.45171509570446)
    drift483 = DRIFT(true, 14.512091095700818)
    kquad187 = QUAD(true, 1.11, -0.09203165083457603)
    drift484 = DRIFT(true, 0.13104999999995925)
    kquad188 = QUAD(true, 0.75, 0.0)
    drift485 = DRIFT(true, 2.1277780000009443)
    kquad189 = QUAD(true, 1.11, 0.07582674963387082)
    drift486 = DRIFT(true, 0.13104999999995925)
    kquad190 = QUAD(true, 0.75, -0.0)
    drift487 = DRIFT(true, 1.2657706279660488)

    #ssbend139 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend139 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift488 = DRIFT(true, 51.25265201186523)
    kquad191 = QUAD(true, 1.811949, 0.04422426805488868)
    drift489 = DRIFT(true, 0.13007550000020274)
    kquad192 = QUAD(true, 0.75, 0.0)
    drift490 = DRIFT(true, 2.678822000000764)
    kquad193 = QUAD(true, 1.11, -0.05157130904514161)
    drift491 = DRIFT(true, 0.13104999999995925)
    kquad194 = QUAD(true, 0.75, -0.0)
    sc_lens123 = SC_lens("sc_lens123", sx[123], sy[123], w, 2.0120386860699)
    drift492 = DRIFT(true, 2.0120386860699)
    sc_lens124 = SC_lens("sc_lens124", sx[124], sy[124], w, 184.0469632651093)

    #ssbend140 = SimpleSBEND(true, 7.807224627859998, 0.032189354254750294)
    sbend140 = SBEND(true, 7.807224627859998, 0.032189354254750294, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift493 = DRIFT(true, 2.983344686070268)
    kquad195 = QUAD(true, 1.11, -0.03159359878005887)
    drift494 = DRIFT(true, 13.683401873552612)
    kquad196 = QUAD(true, 1.11, 0.038587509473826616)
    drift495 = DRIFT(true, 0.13104999999995925)
    kquad197 = QUAD(true, 0.75, 0.0)
    drift496 = DRIFT(true, 12.89260827560065)
    kquad198 = QUAD(true, 0.929744, 0.004937753087673467)
    drift497 = DRIFT(true, 12.89260827560065)
    kquad199 = QUAD(true, 0.75, -0.0)
    drift498 = DRIFT(true, 0.13104999999995925)
    kquad200 = QUAD(true, 1.11, 0.038587509473826616)
    drift499 = DRIFT(true, 13.683401873552612)
    kquad201 = QUAD(true, 1.11, -0.03159359878005887)
    drift500 = DRIFT(true, 4.995383372140168)
    kquad202 = QUAD(true, 0.75, 0.0)
    drift501 = DRIFT(true, 0.13104999999995925)
    kquad203 = QUAD(true, 1.11, -0.05157130904514161)
    drift502 = DRIFT(true, 2.678822000000764)
    kquad204 = QUAD(true, 0.75, -0.0)
    drift503 = DRIFT(true, 0.13007550000020274)
    kquad205 = QUAD(true, 1.811949, 0.04422426805488868)
    drift504 = DRIFT(true, 51.25265201186522)

    #ssbend141 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend141 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift505 = DRIFT(true, 1.2657706279660488)
    kquad206 = QUAD(true, 0.75, 0.0)
    drift506 = DRIFT(true, 0.13104999999995925)
    kquad207 = QUAD(true, 1.11, 0.07582674963387082)
    drift507 = DRIFT(true, 2.1277780000009443)
    kquad208 = QUAD(true, 0.75, -0.0)
    drift508 = DRIFT(true, 0.13104999999995925)
    kquad209 = QUAD(true, 1.11, -0.09203165083457603)
    drift509 = DRIFT(true, 14.51209109570027)
    kquad210 = QUAD(true, 1.11, 0.014042704606404404)
    drift510 = DRIFT(true, 2.121437125866578)

    #ssbend142 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend142 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift511 = DRIFT(true, 2.121437125866578)
    kquad211 = QUAD(true, 1.11, 0.04618735786934114)
    drift512 = DRIFT(true, 8.621900933294455)
    sc_lens125 = SC_lens("sc_lens125", sx[125], sy[125], w, 82.27276226796448)

    #ssbend143 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend143 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift513 = DRIFT(true, 1.2431970232646563)
    ksext95 = KSEXT(true, 0.75, -0.6290818079014571)
    drift514 = DRIFT(true, 0.13104999999995925)
    kquad212 = QUAD(true, 1.11, -0.08364335555329494)
    drift515 = DRIFT(true, 2.121437125866578)

    #ssbend144 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend144 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift516 = DRIFT(true, 1.240387125865709)
    ksext96 = KSEXT(true, 0.75, 0.39909333141434805)
    drift517 = DRIFT(true, 0.13104999999995925)
    kquad213 = QUAD(true, 1.11, 0.08048071257602774)
    drift518 = DRIFT(true, 0.2952500000001237)
    corrector53 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift519 = DRIFT(true, 1.3261871258664542)

    #ssbend145 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend145 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift520 = DRIFT(true, 1.240387125865709)
    ksext97 = KSEXT(true, 0.75, -0.6290818079014571)
    drift521 = DRIFT(true, 0.13104999999995925)
    kquad214 = QUAD(true, 1.11, -0.08364335555329494)
    drift522 = DRIFT(true, 0.2952500000001237)
    corrector54 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift523 = DRIFT(true, 1.3261871258664542)

    #ssbend146 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend146 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift524 = DRIFT(true, 1.240387125865709)
    ksext98 = KSEXT(true, 0.75, 0.39909333141434805)
    drift525 = DRIFT(true, 0.13104999999995925)
    kquad215 = QUAD(true, 1.11, 0.08048071257602774)
    drift526 = DRIFT(true, 0.2952500000001237)
    corrector55 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift527 = DRIFT(true, 1.3261871258664542)

    #ssbend147 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend147 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift528 = DRIFT(true, 1.240387125865709)
    ksext99 = KSEXT(true, 0.75, -0.6290818079014571)
    drift529 = DRIFT(true, 0.13104999999995925)
    kquad216 = QUAD(true, 1.11, -0.08364335555329494)
    drift530 = DRIFT(true, 0.2952500000001237)
    corrector56 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift531 = DRIFT(true, 1.3261871258664542)

    #ssbend148 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend148 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift532 = DRIFT(true, 1.240387125865709)
    ksext100 = KSEXT(true, 0.75, 0.39909333141434805)
    drift533 = DRIFT(true, 0.13104999999995925)
    kquad217 = QUAD(true, 1.11, 0.08048071257602774)
    drift534 = DRIFT(true, 0.2952500000001237)
    corrector57 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift535 = DRIFT(true, 1.3261871258664542)
    sc_lens126 = SC_lens("sc_lens126", sx[126], sy[126], w, 9.440656000000217)

    #ssbend149 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend149 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens127 = SC_lens("sc_lens127", sx[127], sy[127], w, 1.240387125865709)
    drift536 = DRIFT(true, 1.240387125865709)
    sc_lens128 = SC_lens("sc_lens128", sx[128], sy[128], w, 72.72726413279725)
    ksext101 = KSEXT(true, 0.75, -0.6290818079014571)
    drift537 = DRIFT(true, 0.13104999999995925)
    kquad218 = QUAD(true, 1.11, -0.08364335555329494)
    drift538 = DRIFT(true, 0.2952500000001237)
    corrector58 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift539 = DRIFT(true, 1.3261871258664542)

    #ssbend150 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend150 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift540 = DRIFT(true, 1.240387125865709)
    ksext102 = KSEXT(true, 0.75, 0.39909333141434805)
    drift541 = DRIFT(true, 0.13104999999995925)
    kquad219 = QUAD(true, 1.11, 0.08048071257602774)
    drift542 = DRIFT(true, 0.2952500000001237)
    corrector59 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift543 = DRIFT(true, 1.3261871258664542)

    #ssbend151 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend151 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift544 = DRIFT(true, 1.240387125865709)
    ksext103 = KSEXT(true, 0.75, -0.6290818079014571)
    drift545 = DRIFT(true, 0.13104999999995925)
    kquad220 = QUAD(true, 1.11, -0.08364335555329494)
    drift546 = DRIFT(true, 0.2952500000001237)
    corrector60 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift547 = DRIFT(true, 1.3261871258664542)

    #ssbend152 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend152 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift548 = DRIFT(true, 1.240387125865709)
    ksext104 = KSEXT(true, 0.75, 0.39909333141434805)
    drift549 = DRIFT(true, 0.13104999999995925)
    kquad221 = QUAD(true, 1.11, 0.08048071257602774)
    drift550 = DRIFT(true, 0.2952500000001237)
    corrector61 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift551 = DRIFT(true, 1.3261871258664542)

    #ssbend153 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend153 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift552 = DRIFT(true, 1.240387125865709)
    ksext105 = KSEXT(true, 0.75, -0.6290818079014571)
    drift553 = DRIFT(true, 0.13104999999995925)
    kquad222 = QUAD(true, 1.11, -0.08364335555329494)
    drift554 = DRIFT(true, 0.2952500000001237)
    corrector62 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift555 = DRIFT(true, 1.3261871258664542)

    #ssbend154 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend154 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens129 = SC_lens("sc_lens129", sx[129], sy[129], w, 1.240387125865709)
    drift556 = DRIFT(true, 1.240387125865709)
    sc_lens130 = SC_lens("sc_lens130", sx[130], sy[130], w, 15.54353025173259)
    ksext106 = KSEXT(true, 0.75, 0.39909333141434805)
    drift557 = DRIFT(true, 0.13104999999995925)
    kquad223 = QUAD(true, 1.11, 0.08048071257602774)
    drift558 = DRIFT(true, 0.2952500000001237)
    corrector63 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift559 = DRIFT(true, 1.3261871258664542)

    #ssbend155 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend155 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift560 = DRIFT(true, 1.240387125865709)
    ksext107 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens131 = SC_lens("sc_lens131", sx[131], sy[131], w, 0.13104999999995925)
    drift561 = DRIFT(true, 0.13104999999995925)
    sc_lens132 = SC_lens("sc_lens132", sx[132], sy[132], w, 1.1100000000001273)
    kquad224 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens133 = SC_lens("sc_lens133", sx[133], sy[133], w, 0.2952500000001237)
    drift562 = DRIFT(true, 0.2952500000001237)
    sc_lens134 = SC_lens("sc_lens134", sx[134], sy[134], w, 0.5)
    corrector64 = CORRECTOR(true, 0.5, 0.0, 0.0)
    sc_lens135 = SC_lens("sc_lens135", sx[135], sy[135], w, 12.88828025173234)
    drift563 = DRIFT(true, 1.3261871258664542)

    #ssbend156 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend156 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift564 = DRIFT(true, 1.240387125865709)
    ksext108 = KSEXT(true, 0.75, 0.39909333141434805)
    drift565 = DRIFT(true, 0.13104999999995925)
    sc_lens136 = SC_lens("sc_lens136", sx[136], sy[136], w, 18.024967377599296)
    kquad225 = QUAD(true, 1.11, 0.08048071257602774)
    drift566 = DRIFT(true, 0.2952500000001237)
    corrector65 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift567 = DRIFT(true, 1.3261871258664542)

    #ssbend157 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend157 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift568 = DRIFT(true, 1.240387125865709)
    ksext109 = KSEXT(true, 0.75, -0.6290818079014571)
    drift569 = DRIFT(true, 0.13104999999995925)
    kquad226 = QUAD(true, 1.11, -0.08364335555329494)
    drift570 = DRIFT(true, 2.121437125866578)
    sc_lens137 = SC_lens("sc_lens137", sx[137], sy[137], w, 44.38059075519777)

    #ssbend158= SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend158 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift571 = DRIFT(true, 1.240387125865709)
    ksext110 = KSEXT(true, 0.75, 0.39909333141434805)
    drift572 = DRIFT(true, 0.13104999999995925)
    kquad227 = QUAD(true, 1.11, 0.08048071257602774)
    drift573 = DRIFT(true, 2.121437125866578)

    #ssbend159 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend159 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift574 = DRIFT(true, 1.240387125865709)
    ksext111 = KSEXT(true, 0.75, -0.6290818079014571)
    drift575 = DRIFT(true, 0.13104999999995925)
    kquad228 = QUAD(true, 1.11, -0.08364335555329494)
    drift576 = DRIFT(true, 2.121437125866578)

    #ssbend160 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend160 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift577 = DRIFT(true, 1.240387125865709)
    ksext112 = KSEXT(true, 0.75, 0.39909333141434805)
    drift578 = DRIFT(true, 0.13104999999995925)
    kquad229 = QUAD(true, 1.11, 0.08048071257602774)
    drift579 = DRIFT(true, 2.121437125866578)
    sc_lens138 = SC_lens("sc_lens138", sx[138], sy[138], w, 9.440656000000217)

    #ssbend161 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend161 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens139 = SC_lens("sc_lens139", sx[139], sy[139], w, 1.240387125865709)
    drift580 = DRIFT(true, 1.240387125865709)
    sc_lens140 = SC_lens("sc_lens140", sx[140], sy[140], w, 66.23884489036527)
    ksext113 = KSEXT(true, 0.75, -0.6290818079014571)
    drift581 = DRIFT(true, 0.13104999999995925)
    kquad230 = QUAD(true, 1.11, -0.08364335555329494)
    drift582 = DRIFT(true, 2.121437125866578)

    #ssbend162 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend162 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift583 = DRIFT(true, 1.240387125865709)
    ksext114 = KSEXT(true, 0.75, 0.39909333141434805)
    drift584 = DRIFT(true, 0.13104999999995925)
    kquad231 = QUAD(true, 1.11, 0.08048071257602774)
    drift585 = DRIFT(true, 2.121437125866578)

    #ssbend163 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend163 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift586 = DRIFT(true, 1.240387125865709)
    ksext115 = KSEXT(true, 0.75, -0.6290818079014571)
    drift587 = DRIFT(true, 0.13104999999995925)
    kquad232 = QUAD(true, 1.11, -0.08364335555329494)
    drift588 = DRIFT(true, 2.121437125866578)

    #ssbend164 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend164 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift589 = DRIFT(true, 1.240387125865709)
    ksext116 = KSEXT(true, 0.75, 0.39909333141434805)
    drift590 = DRIFT(true, 0.13104999999995925)
    kquad233 = QUAD(true, 1.11, 0.08048071257602774)
    drift591 = DRIFT(true, 2.121437125866578)

    #ssbend165 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend165 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift592 = DRIFT(true, 1.240387125865709)
    ksext117 = KSEXT(true, 0.75, -0.6290818079014571)
    drift593 = DRIFT(true, 0.13104999999995925)
    kquad234 = QUAD(true, 1.11, -0.08364335555329494)
    drift594 = DRIFT(true, 2.1242470232646156)

    #ssbend166 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend166 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens141 = SC_lens("sc_lens141", sx[141], sy[141], w, 106.89259363229303)
    drift595 = DRIFT(true, 7.740850933294496)
    ksext118 = KSEXT(true, 0.75, 0.39909333141434805)
    drift596 = DRIFT(true, 0.13104999999995925)
    kquad235 = QUAD(true, 1.11, 0.07952250035938109)
    drift597 = DRIFT(true, 2.121437125866578)

    #ssbend167 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend167 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift598 = DRIFT(true, 2.121437125866578)
    kquad236 = QUAD(true, 1.11, -0.08049907581266105)
    drift599 = DRIFT(true, 13.701175095700457)
    kquad237 = QUAD(true, 0.929744, 0.08736049017101663)
    drift600 = DRIFT(true, 2.1243750232642924)

    #ssbend168 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend168 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift601 = DRIFT(true, 8.621900933295365)
    kquad238 = QUAD(true, 1.11, -0.0896136513832874)
    drift602 = DRIFT(true, 0.13104999999995925)
    kquad239 = QUAD(true, 0.75, -0.002379647064218151)
    drift603 = DRIFT(true, 2.503996051602371)

    #ssbend169 = SimpleSBEND(true, 6.915999880527922, 0.028514815544784158)
    sbend169 = SBEND(true, 6.915999880527922, 0.028514815544784158, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift604 = DRIFT(true, 3.3850460027033478)
    kquad240 = QUAD(true, 1.11, 0.0896136513832874)
    drift605 = DRIFT(true, 0.13104999999995925)
    kquad241 = QUAD(true, 0.75, 0.003958379209394966)
    drift606 = DRIFT(true, 5.137975500000721)
    kquad242 = QUAD(true, 1.811949, -0.08993340871579382)
    drift607 = DRIFT(true, 0.13007550000020274)
    kquad243 = QUAD(true, 0.75, 0.03462226952510231)
    drift608 = DRIFT(true, 11.985625600001185)
    rfca2 = RFCA(true, 0.0, 0.874, 15.8e6, 1.9705169313582847e8, 2.75e11, 2520.0, 0.0)
    drift609 = DRIFT(true, 0.5)
    rfca3 = RFCA(true, 0.0, 0.874, 15.8e6, 1.9705169313582847e8, 2.75e11, 2520.0, 0.0)
    drift610 = DRIFT(true, 0.5)
    rfca4 = RFCA(true, 0.0, 0.874, 15.8e6, 1.9705169313582847e8, 2.75e11, 2520.0, 0.0)
    drift611 = DRIFT(true, 0.5)
    rfca5 = RFCA(true, 0.0, 0.874, 15.8e6, 1.9705169313582847e8, 2.75e11, 2520.0, 0.0)
    drift612 = DRIFT(true, 0.5)
    rfca6 = RFCA(true, 0.0, 0.874, 15.8e6, 1.9705169313582847e8, 2.75e11, 2520.0, 0.0)
    drift613 = DRIFT(true, 3.778172999999697)
    rfca7 = RFCA(true, 0.0, 3.3948, 15.8e6, 2.463146164197856e7, 2.75e11, 315.0, 0.0)
    drift614 = DRIFT(true, 0.5)
    rfca8 = RFCA(true, 0.0, 3.3948, 15.8e6, 2.463146164197856e7, 2.75e11, 315.0, 0.0)
    sc_lens142 = SC_lens("sc_lens142", sx[142], sy[142], w, 4.3654124230242815)
    drift615 = DRIFT(true, 4.3654124230242815)
    sc_lens143 = SC_lens("sc_lens143", sx[143], sy[143], w, 0.900000000000091)
    kquad244 = QUAD(true, 0.9, 0.0)
    sc_lens144 = SC_lens("sc_lens144", sx[144], sy[144], w, 2.9059542599998167)
    drift616 = DRIFT(true, 2.9059542599998167)
    sc_lens145 = SC_lens("sc_lens145", sx[145], sy[145], w, 2.1004840000000513)
    kquad245 = QUAD(true, 2.100484, 0.05424917393519864)
    sc_lens146 = SC_lens("sc_lens146", sx[146], sy[146], w, 1.8607394999999087)
    drift617 = DRIFT(true, 1.8607394999999087)
    sc_lens147 = SC_lens("sc_lens147", sx[147], sy[147], w, 109.62240858627774)
    kquad246 = QUAD(true, 3.391633, -0.05493718049433041)
    drift618 = DRIFT(true, 1.6766315000004397)
    kquad247 = QUAD(true, 1.44, 0.05577876407684902)
    drift619 = DRIFT(true, 3.264648560000751)

    #ssbend170 = SimpleSBEND(true, 5.000007675986592, -0.006069983199868808)
    sbend170 = SBEND(true, 5.000007675986592, -0.006069983199868808, -0.003034991599934404, -0.003034991599934404, (0.0, 0.0, 0.0, 0.0))
    drift620 = DRIFT(true, 2.995289165633949)
    corrector66 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift621 = DRIFT(true, 0.1000000000003638)
    corrector67 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift622 = DRIFT(true, 0.1000000000003638)
    corrector68 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift623 = DRIFT(true, 0.1000000000003638)
    corrector69 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift624 = DRIFT(true, 0.1000000000003638)
    corrector70 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift625 = DRIFT(true, 0.1000000000003638)
    corrector71 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift626 = DRIFT(true, 0.1000000000003638)
    corrector72 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift627 = DRIFT(true, 0.1000000000003638)
    corrector73 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift628 = DRIFT(true, 0.1000000000003638)
    corrector74 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift629 = DRIFT(true, 0.1000000000003638)
    corrector75 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift630 = DRIFT(true, 8.200000000000728)
    corrector76 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift631 = DRIFT(true, 0.1000000000003638)
    corrector77 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift632 = DRIFT(true, 0.1000000000003638)
    corrector78 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift633 = DRIFT(true, 0.1000000000003638)
    corrector79 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift634 = DRIFT(true, 0.1000000000003638)
    corrector80 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift635 = DRIFT(true, 0.1000000000003638)
    corrector81 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift636 = DRIFT(true, 0.1000000000003638)
    corrector82 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift637 = DRIFT(true, 0.1000000000003638)
    corrector83 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift638 = DRIFT(true, 0.1000000000003638)
    corrector84 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift639 = DRIFT(true, 0.1000000000003638)
    corrector85 = CORRECTOR(true, 0.9, 0.0, 0.0)
    drift640 = DRIFT(true, 3.1952891656346765)

    #ssbend171 = SimpleSBEND(true, 5.000007675986592, 0.006069983199868808)
    sbend171 = SBEND(true, 5.000007675986592, 0.006069983199868808, 0.003034991599934404, 0.003034991599934404, (0.0, 0.0, 0.0, 0.0))
    drift641 = DRIFT(true, 2.264648560000751)
    kquad248 = QUAD(true, 1.44, -0.05706610893745024)
    drift642 = DRIFT(true, 1.6766315000004397)
    kquad249 = QUAD(true, 3.391633, 0.056219455402784016)
    drift643 = DRIFT(true, 1.8607394999999087)
    kquad250 = QUAD(true, 2.100484, -0.05485224779864115)
    drift644 = DRIFT(true, 2.9059482599996045)
    kquad251 = QUAD(true, 0.9, 0.0)
    drift645 = DRIFT(true, 31.288817023023512)
    kquad252 = QUAD(true, 0.75, -0.009170217484177364)
    drift646 = DRIFT(true, 0.13007550000020274)
    kquad253 = QUAD(true, 1.811949, 0.08993340871579382)
    drift647 = DRIFT(true, 5.137975500000721)
    sc_lens148 = SC_lens("sc_lens148", sx[148], sy[148], w, 61.09178398435415)
    kquad254 = QUAD(true, 0.75, -0.016089282251060044)
    drift648 = DRIFT(true, 0.13104999999995925)
    kquad255 = QUAD(true, 1.11, -0.0896136513832874)
    drift649 = DRIFT(true, 2.508075908110186)

    #ssbend172 = SimpleSBEND(true, 8.698449375192075, 0.035863892964716426)
    sbend172 = SBEND(true, 8.698449375192075, 0.035863892964716426, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift650 = DRIFT(true, 1.6270258592103346)
    kquad256 = QUAD(true, 0.75, 0.02312258002485002)
    drift651 = DRIFT(true, 0.13104999999995925)
    kquad257 = QUAD(true, 1.11, 0.0896136513832874)
    drift652 = DRIFT(true, 8.62737324826685)

    #ssbend173 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend173 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift653 = DRIFT(true, 2.129847338235777)
    kquad258 = QUAD(true, 0.929744, -0.08736049017101663)
    drift654 = DRIFT(true, 13.70117509569991)
    kquad259 = QUAD(true, 1.11, 0.07952250035938109)
    drift655 = DRIFT(true, 2.1389551497341017)

    #ssbend174 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend174 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift656 = DRIFT(true, 2.1389551497341017)
    kquad260 = QUAD(true, 1.11, -0.08049907581266105)
    sc_lens149 = SC_lens("sc_lens149", sx[149], sy[149], w, 0.13104999999995925)
    drift657 = DRIFT(true, 0.13104999999995925)
    sc_lens150 = SC_lens("sc_lens150", sx[150], sy[150], w, 26.265080596405824)
    ksext119 = KSEXT(true, 0.75, -0.6290818079014571)
    drift658 = DRIFT(true, 7.7463232482659805)

    #ssbend175 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend175 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift659 = DRIFT(true, 2.1297193382361)
    kquad261 = QUAD(true, 1.11, 0.08048071257602774)
    drift660 = DRIFT(true, 0.13104999999995925)
    ksext120 = KSEXT(true, 0.75, 0.39909333141434805)
    drift661 = DRIFT(true, 1.257905149733233)

    #ssbend176 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend176 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens151 = SC_lens("sc_lens151", sx[151], sy[151], w, 1.343705149733978)
    drift662 = DRIFT(true, 1.343705149733978)
    sc_lens152 = SC_lens("sc_lens152", sx[152], sy[152], w, 1.905250000000251)
    corrector86 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift663 = DRIFT(true, 0.2952500000001237)
    kquad262 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens153 = SC_lens("sc_lens153", sx[153], sy[153], w, 0.13104999999995925)
    drift664 = DRIFT(true, 0.13104999999995925)
    sc_lens154 = SC_lens("sc_lens154", sx[154], sy[154], w, 0.75)
    ksext121 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens155 = SC_lens("sc_lens155", sx[155], sy[155], w, 30.91503774866851)
    drift665 = DRIFT(true, 1.257905149733233)

    #ssbend177 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend177 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift666 = DRIFT(true, 1.343705149733978)
    corrector87 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift667 = DRIFT(true, 0.2952500000001237)
    kquad263 = QUAD(true, 1.11, 0.08048071257602774)
    drift668 = DRIFT(true, 0.13104999999995925)
    ksext122 = KSEXT(true, 0.75, 0.39909333141434805)
    drift669 = DRIFT(true, 1.257905149733233)

    #ssbend178 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend178 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift670 = DRIFT(true, 1.343705149733978)
    corrector88 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift671 = DRIFT(true, 0.2952500000001237)
    kquad264 = QUAD(true, 1.11, -0.08364335555329494)
    drift672 = DRIFT(true, 0.13104999999995925)
    ksext123 = KSEXT(true, 0.75, -0.6290818079014571)
    drift673 = DRIFT(true, 1.257905149733233)
    sc_lens156 = SC_lens("sc_lens156", sx[156], sy[156], w, 25.612927449201834)

    #ssbend179 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend179 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift674 = DRIFT(true, 1.343705149733978)
    corrector89 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift675 = DRIFT(true, 0.2952500000001237)
    kquad265 = QUAD(true, 1.11, 0.08048071257602774)
    drift676 = DRIFT(true, 0.13104999999995925)
    ksext124 = KSEXT(true, 0.75, 0.39909333141434805)
    drift677 = DRIFT(true, 1.257905149733233)

    #ssbend180 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend180 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift678 = DRIFT(true, 1.343705149733978)
    sc_lens157 = SC_lens("sc_lens157", sx[157], sy[157], w, 0.5)
    corrector90 = CORRECTOR(true, 0.5, 0.0, 0.0)
    sc_lens158 = SC_lens("sc_lens158", sx[158], sy[158], w, 12.98486114973366)
    drift679 = DRIFT(true, 0.2952500000001237)
    kquad266 = QUAD(true, 1.11, -0.08364335555329494)
    drift680 = DRIFT(true, 0.13104999999995925)
    ksext125 = KSEXT(true, 0.75, -0.6290818079014571)
    drift681 = DRIFT(true, 1.257905149733233)

    #ssbend181 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend181 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens159 = SC_lens("sc_lens159", sx[159], sy[159], w, 1.343705149733978)
    drift682 = DRIFT(true, 1.343705149733978)
    sc_lens160 = SC_lens("sc_lens160", sx[160], sy[160], w, 0.5)
    corrector91 = CORRECTOR(true, 0.5, 0.0, 0.0)
    sc_lens161 = SC_lens("sc_lens161", sx[161], sy[161], w, 0.2952500000001237)
    drift683 = DRIFT(true, 0.2952500000001237)
    sc_lens162 = SC_lens("sc_lens162", sx[162], sy[162], w, 1.1100000000001273)
    kquad267 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens163 = SC_lens("sc_lens163", sx[163], sy[163], w, 0.13104999999995925)
    drift684 = DRIFT(true, 0.13104999999995925)
    sc_lens164 = SC_lens("sc_lens164", sx[164], sy[164], w, 0.75)
    ksext126 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens165 = SC_lens("sc_lens165", sx[165], sy[165], w, 1.257905149733233)
    drift685 = DRIFT(true, 1.257905149733233)
    sc_lens166 = SC_lens("sc_lens166", sx[166], sy[166], w, 14.828566299467639)

    #ssbend182 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend182 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift686 = DRIFT(true, 1.343705149733978)
    corrector92 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift687 = DRIFT(true, 0.2952500000001237)
    kquad268 = QUAD(true, 1.11, -0.08364335555329494)
    drift688 = DRIFT(true, 0.13104999999995925)
    ksext127 = KSEXT(true, 0.75, -0.6290818079014571)
    drift689 = DRIFT(true, 1.257905149733233)
    sc_lens167 = SC_lens("sc_lens167", sx[167], sy[167], w, 39.097788598935495)

    #ssbend183 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend183 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift690 = DRIFT(true, 1.343705149733978)
    corrector93 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift691 = DRIFT(true, 0.2952500000001237)
    kquad269 = QUAD(true, 1.11, 0.08048071257602774)
    drift692 = DRIFT(true, 0.13104999999995925)
    ksext128 = KSEXT(true, 0.75, 0.39909333141434805)
    drift693 = DRIFT(true, 1.257905149733233)

    #ssbend184 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend184 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift694 = DRIFT(true, 1.343705149733978)
    corrector94 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift695 = DRIFT(true, 0.2952500000001237)
    kquad270 = QUAD(true, 1.11, -0.08364335555329494)
    drift696 = DRIFT(true, 0.13104999999995925)
    ksext129 = KSEXT(true, 0.75, -0.6290818079014571)
    drift697 = DRIFT(true, 1.257905149733233)

    #ssbend185= SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend185 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens168 = SC_lens("sc_lens168", sx[168], sy[168], w, 18.208571449201827)
    drift698 = DRIFT(true, 1.343705149733978)
    corrector95 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift699 = DRIFT(true, 0.2952500000001237)
    kquad271 = QUAD(true, 1.11, 0.08048071257602774)
    drift700 = DRIFT(true, 0.13104999999995925)
    ksext130 = KSEXT(true, 0.75, 0.39909333141434805)
    drift701 = DRIFT(true, 1.257905149733233)

    #ssbend186 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend186 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift702 = DRIFT(true, 1.343705149733978)
    corrector96 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift703 = DRIFT(true, 0.2952500000001237)
    kquad272 = QUAD(true, 1.11, -0.08364335555329494)
    drift704 = DRIFT(true, 0.13104999999995925)
    sc_lens169 = SC_lens("sc_lens169", sx[169], sy[169], w, 0.75)
    ksext131 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens170 = SC_lens("sc_lens170", sx[170], sy[170], w, 12.837516299467552)
    drift705 = DRIFT(true, 1.257905149733233)

    #ssbend187 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend187 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift706 = DRIFT(true, 1.343705149733978)
    corrector97 = CORRECTOR(true, 0.5, 0.0, 0.0)
    drift707 = DRIFT(true, 0.2952500000001237)
    sc_lens171 = SC_lens("sc_lens171", sx[171], sy[171], w, 1.1100000000001273)
    kquad273 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens172 = SC_lens("sc_lens172", sx[172], sy[172], w, 0.13104999999995925)
    drift708 = DRIFT(true, 0.13104999999995925)
    sc_lens173 = SC_lens("sc_lens173", sx[173], sy[173], w, 0.75)
    ksext132 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens174 = SC_lens("sc_lens174", sx[174], sy[174], w, 1.257905149733233)
    drift709 = DRIFT(true, 1.257905149733233)
    sc_lens175 = SC_lens("sc_lens175", sx[175], sy[175], w, 9.440656000000217)

    #ssbend188 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend188 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens176 = SC_lens("sc_lens176", sx[176], sy[176], w, 1.343705149733978)
    drift710 = DRIFT(true, 1.343705149733978)
    sc_lens177 = SC_lens("sc_lens177", sx[177], sy[177], w, 0.5)
    corrector98 = CORRECTOR(true, 0.5, 0.0, 0.0)
    sc_lens178 = SC_lens("sc_lens178", sx[178], sy[178], w, 0.2952500000001237)
    drift711 = DRIFT(true, 0.2952500000001237)
    sc_lens179 = SC_lens("sc_lens179", sx[179], sy[179], w, 1.1100000000001273)
    kquad274 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens180 = SC_lens("sc_lens180", sx[180], sy[180], w, 0.13104999999995925)
    drift712 = DRIFT(true, 0.13104999999995925)
    sc_lens181 = SC_lens("sc_lens181", sx[181], sy[181], w, 0.75)
    ksext133 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens182 = SC_lens("sc_lens182", sx[182], sy[182], w, 1.257905149733233)
    drift713 = DRIFT(true, 1.257905149733233)
    sc_lens183 = SC_lens("sc_lens183", sx[183], sy[183], w, 9.440656000000217)

    #ssbend189 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend189 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens184 = SC_lens("sc_lens184", sx[184], sy[184], w, 2.1389551497341017)
    drift714 = DRIFT(true, 2.1389551497341017)
    sc_lens185 = SC_lens("sc_lens185", sx[185], sy[185], w, 1.1100000000001273)
    kquad275 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens186 = SC_lens("sc_lens186", sx[186], sy[186], w, 0.13104999999995925)
    drift715 = DRIFT(true, 0.13104999999995925)
    sc_lens187 = SC_lens("sc_lens187", sx[187], sy[187], w, 0.75)
    ksext134 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens188 = SC_lens("sc_lens188", sx[188], sy[188], w, 1.257905149733233)
    drift716 = DRIFT(true, 1.257905149733233)
    sc_lens189 = SC_lens("sc_lens189", sx[189], sy[189], w, 9.440656000000217)

    #ssbend190 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend190 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens190 = SC_lens("sc_lens190", sx[190], sy[190], w, 2.1389551497341017)
    drift717 = DRIFT(true, 2.1389551497341017)
    sc_lens191 = SC_lens("sc_lens191", sx[191], sy[191], w, 1.1100000000001273)
    kquad276 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens192 = SC_lens("sc_lens192", sx[192], sy[192], w, 0.13104999999995925)
    drift718 = DRIFT(true, 0.13104999999995925)
    sc_lens193 = SC_lens("sc_lens193", sx[193], sy[193], w, 0.75)
    ksext135 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens194 = SC_lens("sc_lens194", sx[194], sy[194], w, 1.257905149733233)
    drift719 = DRIFT(true, 1.257905149733233)
    sc_lens195 = SC_lens("sc_lens195", sx[195], sy[195], w, 9.440656000000217)

    #ssbend191 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend191 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens196 = SC_lens("sc_lens196", sx[196], sy[196], w, 2.1389551497341017)
    drift720 = DRIFT(true, 2.1389551497341017)
    sc_lens197 = SC_lens("sc_lens197", sx[197], sy[197], w, 1.1100000000001273)
    kquad277 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens198 = SC_lens("sc_lens198", sx[198], sy[198], w, 0.13104999999995925)
    drift721 = DRIFT(true, 0.13104999999995925)
    sc_lens199 = SC_lens("sc_lens199", sx[199], sy[199], w, 0.75)
    ksext136 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens200 = SC_lens("sc_lens200", sx[200], sy[200], w, 1.257905149733233)
    drift722 = DRIFT(true, 1.257905149733233)
    sc_lens201 = SC_lens("sc_lens201", sx[201], sy[201], w, 9.440656000000217)

    #ssbend192 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend192 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens202 = SC_lens("sc_lens202", sx[202], sy[202], w, 2.1389551497341017)
    drift723 = DRIFT(true, 2.1389551497341017)
    sc_lens203 = SC_lens("sc_lens203", sx[203], sy[203], w, 1.1100000000001273)
    kquad278 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens204 = SC_lens("sc_lens204", sx[204], sy[204], w, 0.13104999999995925)
    drift724 = DRIFT(true, 0.13104999999995925)
    sc_lens205 = SC_lens("sc_lens205", sx[205], sy[205], w, 0.75)
    ksext137 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens206 = SC_lens("sc_lens206", sx[206], sy[206], w, 1.257905149733233)
    drift725 = DRIFT(true, 1.257905149733233)
    sc_lens207 = SC_lens("sc_lens207", sx[207], sy[207], w, 9.440656000000217)

    #ssbend193 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend193 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens208 = SC_lens("sc_lens208", sx[208], sy[208], w, 2.1389551497341017)
    drift726 = DRIFT(true, 2.1389551497341017)
    sc_lens209 = SC_lens("sc_lens209", sx[209], sy[209], w, 1.1100000000001273)
    kquad279 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens210 = SC_lens("sc_lens210", sx[210], sy[210], w, 0.13104999999995925)
    drift727 = DRIFT(true, 0.13104999999995925)
    sc_lens211 = SC_lens("sc_lens211", sx[211], sy[211], w, 0.75)
    ksext138 = KSEXT(true, 0.75, 0.39909333141434805)
    sc_lens212 = SC_lens("sc_lens212", sx[212], sy[212], w, 1.257905149733233)
    drift728 = DRIFT(true, 1.257905149733233)
    sc_lens213 = SC_lens("sc_lens213", sx[213], sy[213], w, 9.440656000000217)

    #ssbend194 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend194 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    sc_lens214 = SC_lens("sc_lens214", sx[214], sy[214], w, 2.1389551497341017)
    drift729 = DRIFT(true, 2.1389551497341017)
    sc_lens215 = SC_lens("sc_lens215", sx[215], sy[215], w, 1.1100000000001273)
    kquad280 = QUAD(true, 1.11, -0.08364335555329494)
    sc_lens216 = SC_lens("sc_lens216", sx[216], sy[216], w, 0.13104999999995925)
    drift730 = DRIFT(true, 0.13104999999995925)
    sc_lens217 = SC_lens("sc_lens217", sx[217], sy[217], w, 0.75)
    ksext139 = KSEXT(true, 0.75, -0.6290818079014571)
    sc_lens218 = SC_lens("sc_lens218", sx[218], sy[218], w, 13.94751629946768)
    drift731 = DRIFT(true, 1.257905149733233)

    #ssbend195 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend195 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift732 = DRIFT(true, 2.1389551497341017)
    kquad281 = QUAD(true, 1.11, 0.08048071257602774)
    sc_lens219 = SC_lens("sc_lens219", sx[219], sy[219], w, 0.13104999999995925)
    drift733 = DRIFT(true, 0.13104999999995925)
    sc_lens220 = SC_lens("sc_lens220", sx[220], sy[220], w, 16.83647144920087)
    ksext140 = KSEXT(true, 0.75, 0.39909333141434805)
    drift734 = DRIFT(true, 1.257905149733233)

    #ssbend196 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend196 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift735 = DRIFT(true, 2.1389551497341017)
    kquad282 = QUAD(true, 1.11, -0.08364335555329494)
    drift736 = DRIFT(true, 0.13104999999995925)
    ksext141 = KSEXT(true, 0.75, -0.6290818079014571)
    drift737 = DRIFT(true, 1.257905149733233)
    sc_lens221 = SC_lens("sc_lens221", sx[221], sy[221], w, 167.98797352452357)

    #ssbend197 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend197 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift738 = DRIFT(true, 2.1389551497341017)
    kquad283 = QUAD(true, 1.11, 0.08048071257602774)
    drift739 = DRIFT(true, 0.13104999999995925)
    ksext142 = KSEXT(true, 0.75, 0.39909333141434805)
    drift740 = DRIFT(true, 4.4386116582218165)
    kquad284 = QUAD(true, 0.75, -0.0)
    drift741 = DRIFT(true, 0.13104999999995925)
    kquad285 = QUAD(true, 1.11, -0.010124193523445024)
    drift742 = DRIFT(true, 2.79312379590192)

    #ssbend198 = SimpleSBEND(true, 2.94942686017, 0.012160550077129212)
    sbend198 = SBEND(true, 2.94942686017, 0.012160550077129212, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift743 = DRIFT(true, 1.758739130235881)
    kquad286 = QUAD(true, 1.11, -0.021207658757208966)
    drift744 = DRIFT(true, 2.1389551497341017)

    #ssbend199 = SimpleSBEND(true, 9.440656, 0.038924026765774174)
    sbend199 = SBEND(true, 9.440656, 0.038924026765774174, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift745 = DRIFT(true, 2.1389551497341017)
    kquad287 = QUAD(true, 1.11, -0.04018877120650051)
    drift746 = DRIFT(true, 13.701175095700457)
    kquad288 = QUAD(true, 0.929744, 0.06885631651853527)
    drift747 = DRIFT(true, 15.323263095700533)
    kquad289 = QUAD(true, 1.11, -0.07448144564520073)
    drift748 = DRIFT(true, 1.3107706329028588)

    #ssbend200 = SimpleSBEND(true, 6.915999880527922, 0.028514815544784158)
    sbend200 = SBEND(true, 6.915999880527922, 0.028514815544784158, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift749 = DRIFT(true, 2.1208401329031403)
    kquad290 = QUAD(true, 1.811949, 0.09200921857209204)
    drift750 = DRIFT(true, 0.13007550000020274)
    kquad291 = QUAD(true, 0.75, 0.051933404287653466)
    drift751 = DRIFT(true, 1.6325791552026203)

    #ssbend201 = SimpleSBEND(true, 8.698449375192075, 0.035863892964716426)
    sbend201 = SBEND(true, 8.698449375192075, 0.035863892964716426, 0.0, 0.0, (0.0, 0.0, 0.0, 0.0))
    drift752 = DRIFT(true, 2.513489155203388)
    kquad292 = QUAD(true, 1.11, -0.09765754532799617)
    drift753 = DRIFT(true, 2.9244080004664283)
    kquad293 = QUAD(true, 3.391633, 0.03256333415663846)
    drift754 = DRIFT(true, 1.1740806999996494)
    drift755 = DRIFT(true, 5.53)
    drift_crabcvt4 = DRIFT(true, 4.0)
    #crabcavity4 = CrabCavity(f=200.0e6, kick_strength= -0.0003876287347981857, strength_factors=SVector(4.0/3.0, -1.0/3.0), phi=0.0)
    drift756 = DRIFT(true, 5.53)
    drift757 = DRIFT(true, 1.0)

    #ssbend202 = SimpleSBEND(true, 3.0774350498350653, 0.016774494326212253)
    sbend202 = SBEND(true, 3.0774350498350653, 0.016774494326212253, 0.008387247163106126, 0.008387247163106126, (0.0, 0.0, 0.0, 0.0))
    drift758 = DRIFT(true, 1.0)
    corrector99 = CORRECTOR(true, 0.25, 0.0, 0.0)
    drift759 = DRIFT(true, 0.1499999999996362)
    kquad294 = QUAD(true, 0.25, 0.0)
    drift760 = DRIFT(true, 0.1499999999996362)
    kquad295 = QUAD(true, 0.75, 0.010493191517541332)
    drift761 = DRIFT(true, 15.232636804253886)
    yrotation15 = YROTATION(0.0238032985038345683)
    translation14 = TRANSLATION(-1.53882030013441119e-02, 0.0)

    #ssbend203 = SimpleSBEND(true, 1.5, 0.0)
    sbend203 = SBEND(true, 1.5, 0.0, 0.0, 0.0, (-0.0029434339927466835, 0.0, 0.0, 0.0))
    translation15 = TRANSLATION(-1.70096429725014632e-02, 0.0)
    yrotation16 = YROTATION(-0.019387114216668960)
    drift762 = DRIFT(true, 0.5016850837464517)
    yrotation17 = YROTATION(0.0125950476108859111)
    translation16 = TRANSLATION(-6.26799876724247647e-03, 0.0)

    #ssbend204 = SimpleSBEND(true, 3.0, 0.0)
    sbend204 = SBEND(true, 3.0, 0.0, 0.0, 0.0, (-0.0037070649921312525, 0.0, 0.0, 0.0))
    translation17 = TRANSLATION(-1.48375342617892581e-02, 0.0)
    yrotation18 = YROTATION(-0.00147507561726256458)
    drift763 = DRIFT(true, 0.5015444596829184)
    yrotation19 = YROTATION(0.0154668927288380952)
    translation18 = TRANSLATION(-1.13897121786721012e-02, 0.0)
    kquad296 = QUAD(true, 3.8, 0.037643704139219386)
    translation19 = TRANSLATION(-4.51593211840057920e-02, 0.0)
    yrotation20 = YROTATION(-0.0129367560655846096)
    drift764 = DRIFT(true, 0.4010213247456704)
    yrotation21 = YROTATION(0.0131828003697269328)
    translation20 = TRANSLATION(4.55987368366134183e-06, 0.0)
    kquad297 = QUAD(true, 1.61, -0.05252692321374404)
    translation21 = TRANSLATION(-2.17131032452377963e-02, 0.0)
    yrotation22 = YROTATION(-0.0140902338121864472)
    drift765 = DRIFT(true, 0.40059577412102954)
    yrotation23 = YROTATION(0.00676920671694013470)
    translation22 = TRANSLATION(4.05191841125844728e-03, 0.0)
    kquad298 = QUAD(true, 1.46, -0.09073171512043103)
    translation23 = TRANSLATION(-1.46541743061257106e-02, 0.0)
    yrotation24 = YROTATION(-0.00798771680129673443)
    drift766 = DRIFT(true, 0.4006259721118113)
    yrotation25 = YROTATION(0.00695370413729287911)
    translation24 = TRANSLATION(3.55265096116321247e-03, 0.0)

    #ssbend205 = SimpleSBEND(true, 0.6, 0.0)
    sbend205 = SBEND(true, 0.6, 0.0, 0.0, 0.0, (-0.0035940201249179435, 0.0, 0.0, 0.0))
    translation25 = TRANSLATION(-7.07734721058384929e-03, 0.0)
    yrotation26 = YROTATION(-0.00479514821232049273)
    drift767 = DRIFT(true, 0.9013554989205659)
    translation26 = TRANSLATION(-3.02264219559301335e-02, 0.0)
    yrotation27 = YROTATION(0.0267043931616361939)

    #ssbend206 = SimpleSBEND(true, 1.2, 0.0)
    sbend206 = SBEND(true, 1.2, 0.0, 0.0, 0.0, (-0.001290809102865348, -0.008854545281644094, 0.0, 0.0))
    translation27 = TRANSLATION(-7.49049089865311268e-04, 0.0)
    yrotation28 = YROTATION(-0.0250000000000000014)
    drift768 = DRIFT(true, 3.8024379395737924)
    translation28 = TRANSLATION(-4.99947918294246646e-02, 0.0)
    yrotation29 = YROTATION(0.0250000000000000014)
    drift769 = DRIFT(true, 2.0)
    yrotation30 = YROTATION(-0.0250000000000000014)

        ring = Lattice([yrotation1,
            sc_lens1, 
            #marker("#marker_sc_lens1"),
            drift1,
            translation1,
            yrotation2,
            drift2,
            kquad1,
            drift3,
            kquad2,
            drift4,
            kquad3,
            drift5,
            kquad4,
            drift6,
            drift_crabcvt,
            drift_crabcvt1,
            drift_crabcvt1_1,
            drift8,
            kquad5,
            sc_lens2, 
            #marker("#marker_sc_lens2"),
            drift10,
            sc_lens3,
            #marker("#marker_sc_lens3"),
            sbend1,
            sc_lens4, 
            #marker("#marker_sc_lens4"),
            drift11,
            sc_lens5, 
            #marker("#marker_sc_lens5"),
            kquad6,
            drift12,
            kquad7,
            drift13,
            kquad8,
            drift14,
            kquad9,
            drift15,
            kquad10,
            drift16,
            sc_lens6, 
            #marker("#marker_sc_lens6"),
            sbend2,
            drift17,
            kquad11,
            drift18,
            kquad12,
            drift19,
            sbend3,
            drift20,
            kquad13,
            drift21,
            sbend4,
            drift22,
            kquad14,
            drift23,
            sbend5,
            sc_lens7, 
            #marker("#marker_sc_lens7"),
            drift24,
            sc_lens8, 
            #marker("#marker_sc_lens8"),
            kquad15,
            sc_lens9, 
            #marker("#marker_sc_lens9"),
            drift25,
            sc_lens10, 
            #marker("#marker_sc_lens10"),
            sbend6,
            drift26,
            ksext1,
            drift27,
            kquad16,
            drift28,
            sbend7,
            drift29,
            ksext2,
            drift30,
            kquad17,
            drift31,
            corrector1,
            drift32,
            sbend8,
            drift33,
            ksext3,
            drift34,
            kquad18,
            drift35,
            corrector2,
            drift36,
            sbend9,
            drift37,
            ksext4,
            sc_lens11, 
            #marker("#marker_sc_lens11"),
            drift38,
            sc_lens12, 
            #marker("#marker_sc_lens12"),
            kquad19,
            drift39,
            corrector3,
            drift40,
            sbend10,
            drift41,
            ksext5,
            drift42,
            kquad20,
            drift43,
            sc_lens13, 
            #marker("#marker_sc_lens13"),
            corrector4,
            sc_lens14, 
            #marker("#marker_sc_lens14"),
            drift44,
            sbend11,
            drift45,
            ksext6,
            drift46,
            kquad21,
            drift47,
            corrector5,
            drift48,
            sc_lens15, 
            #marker("#marker_sc_lens15"),
            sbend12,
            drift49,
            ksext7,
            drift50,
            kquad22,
            drift51,
            corrector6,
            drift52,
            sbend13,
            drift53,
            ksext8,
            drift54,
            kquad23,
            drift55,
            corrector7,
            drift56,
            sbend14,
            drift57,
            ksext9,
            drift58,
            kquad24,
            drift59,
            corrector8,
            drift60,
            sbend15,
            drift61,
            ksext10,
            drift62,
            kquad25,
            drift63,
            corrector9,
            drift64,
            sbend16,
            drift65,
            sc_lens16, 
            #marker("#marker_sc_lens16"),
            ksext11,
            drift66,
            kquad26,
            drift67,
            corrector10,
            drift68,
            sbend17,
            drift69,
            ksext12,
            drift70,
            kquad27,
            drift71,
            corrector11,
            drift72,
            sbend18,
            drift73,
            sc_lens17, 
            #marker("#marker_sc_lens17"),
            ksext13,
            sc_lens18, 
            #marker("#marker_sc_lens18"),
            drift74,
            sc_lens19, 
            #marker("#marker_sc_lens19"),
            kquad28,
            drift75,
            corrector12,
            drift76,
            sbend19,
            drift77,
            ksext14,
            drift78,
            kquad29,
            drift79,
            corrector13,
            drift80,
            sbend20,
            drift81,
            ksext15,
            drift82,
            kquad30,
            drift83,
            sbend21,
            drift84,
            ksext16,
            drift85,
            kquad31,
            drift86,
            sbend22,
            drift87,
            ksext17,
            drift88,
            kquad32,
            drift89,
            sbend23,
            drift90,
            sc_lens20, 
            #marker("#marker_sc_lens20"),
            ksext18,
            sc_lens21, 
            #marker("#marker_sc_lens21"),
            drift91,
            sc_lens22, 
            #marker("#marker_sc_lens22"),
            kquad33,
            sc_lens23, 
            #marker("#marker_sc_lens23"),
            drift92,
            sc_lens24, 
            #marker("#marker_sc_lens24"),
            sbend24,
            sc_lens25, 
            #marker("#marker_sc_lens25"),
            drift93,
            sc_lens26, 
            #marker("#marker_sc_lens26"),
            ksext19,
            drift94,
            kquad34,
            drift95,
            sbend25,
            drift96,
            ksext20,
            drift97,
            kquad35,
            drift98,
            sbend26,
            drift99,
            ksext21,
            drift100,
            sc_lens27, 
            #marker("#marker_sc_lens27"),
            kquad36,
            
            sc_lens28, 
            #marker("#marker_sc_lens28"),
            drift101,
            sbend27,
            drift102,
            ksext22,
            drift103,
            kquad37,
            drift104,
            sbend28,
            drift105,
            ksext23,
            drift106,
            kquad38,
            drift107,
            sbend29,
            drift108,
            kquad39,
            drift109,
            kquad40,
            drift110,
            sbend30,
            drift111,
            kquad41,
            drift112,
            sc_lens29,
            #marker("#marker_sc_lens29"),
            sbend31,
            drift113,
            kquad42,
            drift114,
            sbend32,
            drift115,
            kquad43,
            drift116,
            sc_lens30,
            #marker("#marker_sc_lens30"),
            kquad44,
            sc_lens31,
            #marker("#marker_sc_lens31"),
            drift117,
            sc_lens32,
            #marker("#marker_sc_lens32"),
            kquad45,
            sc_lens33,
            #marker("#marker_sc_lens33"),
            drift118,
            sc_lens34,
            #marker("#marker_sc_lens34"),
            kquad46,
            sc_lens35,
            #marker("#marker_sc_lens35"),
            drift119,
            sc_lens36,
            #marker("#marker_sc_lens36"),
            drift_crabcvt2,
            sc_lens37,
            #marker("#marker_sc_lens37"),
            drift120,
            sc_lens38,
            #marker("#marker_sc_lens38"),
            kquad47,
            sc_lens39,
            #marker("#marker_sc_lens39"),
            drift121,
            sc_lens40,
            #marker("#marker_sc_lens40"),
            kquad48,
            sc_lens41,
            #marker("#marker_sc_lens41"),
            drift122,
            sc_lens42,
            #marker("#marker_sc_lens42"),
            sbend33,
            sc_lens43,
            #marker("#marker_sc_lens43"),
            drift123,
            sc_lens44,
            #marker("#marker_sc_lens44"),
            kquad49,
            drift124,
            kquad50,
            drift125,
            kquad51,
            drift126,
            sbend34,
            drift127,
            translation2,
            yrotation3,
            sbend35,
            yrotation4,
            translation3,
            drift128,
            translation4,
            yrotation5,
            kquad52,
            yrotation6,
            translation5,
            drift129,
            translation6,
            yrotation7,
            kquad53,
            yrotation8,
            translation7,
            drift130,
            translation8,
            yrotation9,
            kquad54,
            yrotation10,
            translation9,
            drift131,
            translation10,
            yrotation11,
            kquad55,
            yrotation12,
            translation11,
            drift132,
            translation12,
            yrotation13,
            sbend36,
            yrotation14,
            translation13,
            drift133,
            drift134,
            drift135,
            drift136,
            kquad56,
            drift137,
            kquad57,
            drift138,
            kquad58,
            drift139,
            kquad59,
            drift140,
            drift141,
            drift_crabcvt3,
            drift142,
            drift143,
            kquad60,
            drift144,
            kquad61,
            drift145,
            sbend37,
            drift146,
            sc_lens45,
            #marker("#marker_sc_lens45"),
            kquad62,
            sc_lens46,
            #marker("#marker_sc_lens46"),
            drift147,
            sc_lens47,
            #marker("#marker_sc_lens47"),
            kquad63,
            drift148,
            sbend38,
            drift149,
            kquad64,
            drift150,
            kquad65,
            drift151,
            sc_lens48,
            #marker("#marker_sc_lens48"),
            sbend39,
            drift152,
            kquad66,
            drift153,
            kquad67,
            drift154,
            sbend40,
            drift155,
            kquad68,
            sc_lens49,
            #marker("#marker_sc_lens49"),
            drift156,
            sc_lens50,
            #marker("#marker_sc_lens50"),
            ksext24,
            drift157,
            sbend41,
            drift158,
            corrector14,
            sc_lens51,
            #marker("#marker_sc_lens51"),
            drift159,
            sc_lens52,
            #marker("#marker_sc_lens52"),
            kquad69,
            drift160,
            ksext25,
            drift161,
            sbend42,
            drift162,
            corrector15,
            drift163,
            kquad70,
            drift164,
            ksext26,
            drift165,
            sbend43,
            drift166,
            corrector16,
            drift167,
            kquad71,
            drift168,
            ksext27,
            drift169,
            sbend44,
            drift170,
            corrector17,
            drift171,
            kquad72,
            drift172,
            ksext28,
            drift173,
            sbend45,
            drift174,
            corrector18,
            drift175,
            kquad73,
            drift176,
            ksext29,
            drift177,
            sbend46,
            drift178,
            corrector19,
            drift179,
            kquad74,
            drift180,
            ksext30,
            drift181,
            sc_lens53,
            #marker("#marker_sc_lens53"),
            sbend47,
            drift182,
            corrector20,
            drift183,
            sc_lens54,
            #marker("#marker_sc_lens54"),
            kquad75,
            drift184,
            ksext31,
            drift185,
            sbend48,
            drift186,
            corrector21,
            drift187,
            kquad76,
            drift188,
            ksext32,
            drift189,
            sbend49,
            sc_lens55,
            #marker("#marker_sc_lens55"),
            drift190,
            corrector22,
            drift191,
            kquad77,
            drift192,
            ksext33,
            drift193,
            sbend50,
            drift194,
            corrector23,
            drift195,
            kquad78,
            drift196,
            ksext34,
            drift197,
            sbend51,
            drift198,
            corrector24,
            drift199,
            kquad79,
            drift200,
            ksext35,
            drift201,
            sc_lens56,
            #marker("#marker_sc_lens56"),
            sbend52,
            drift202,
            corrector25,
            drift203,
            kquad80,
            sc_lens57,
            #marker("#marker_sc_lens57"),
            drift204,
            sc_lens58,
            #marker("#marker_sc_lens58"),
            ksext36,
            drift205,
            sbend53,
            drift206,
            corrector26,
            drift207,
            kquad81,
            drift208,
            ksext37,
            drift209,
            sbend54,
            sc_lens59,
            #marker("#marker_sc_lens59"),
            drift210,
            kquad82,
            sc_lens60,
            #marker("#marker_sc_lens60"),
            drift211,
            ksext38,
            drift212,
            sbend55,
            drift213,
            kquad83,
            drift214,
            ksext39,
            drift215,
            sbend56,
            drift216,
            kquad84,
            drift217,
            ksext40,
            drift218,
            sbend57,
            drift219,
            kquad85,
            drift220,
            ksext41,
            drift221,
            sbend58,
            drift222,
            kquad86,
            drift223,
            ksext42,
            drift224,
            sbend59,
            drift225,
            sc_lens61,
            #marker("#marker_sc_lens61"),
            kquad87,
            drift226,
            ksext43,
            drift227,
            sbend60,
            drift228,
            kquad88,
            drift229,
            ksext44,
            drift230,
            sbend61,
            drift231,
            kquad89,
            drift232,
            ksext45,
            drift233,
            sbend62,
            drift234,
            sc_lens62,
            #marker("#marker_sc_lens62"),
            kquad90,
            sc_lens63,
            #marker("#marker_sc_lens63"),
            drift235,
            sc_lens64,
            #marker("#marker_sc_lens64"),
            ksext46,
            sc_lens65,
            #marker("#marker_sc_lens65"),
            drift236,
            sc_lens66,
            #marker("#marker_sc_lens66"),
            sbend63,
            sc_lens67,
            #marker("#marker_sc_lens67"),
            drift237,
            sc_lens68,
            #marker("#marker_sc_lens68"),
            kquad91,
            sc_lens69,
            #marker("#marker_sc_lens69"),
            drift238,
            sc_lens70,
            #marker("#marker_sc_lens70"),
            sbend64,
            drift239,
            kquad92,
            drift240,
            kquad93,
            drift241,
            sbend65,
            drift242,
            kquad94,
            drift243,
            kquad95,
            drift244,
            sbend66,
            drift245,
            kquad96,
            drift246,
            kquad97,
            drift247,
            kquad98,
            drift248,
            kquad99,
            drift249,
            sbend67,
            sc_lens71,
            #marker("#marker_sc_lens71"),

            drift250,
            sbend68,
            drift251,
            sbend69,
            drift252,
            sbend70,
            drift253,
            sbend71,
            drift254,
            kquad100,
            drift255,
            kquad101,
            drift256,
            kquad102,
            drift257,
            rfca1,
            sc_lens72,
            #marker("#marker_sc_lens72"),
            drift258,
            sc_lens73,
            #marker("#marker_sc_lens73"),
            sbend72,
            drift259,
            sbend73,
            drift260,
            kquad103,
            drift261,
            kquad104,
            sc_lens74,
            #marker("#marker_sc_lens74"),
            drift262,
            kquad105,
            drift263,
            sbend74,
            drift264,
            sbend75,
            drift265,
            sbend76,
            drift266,
            sbend77,
            drift267,
            sbend78,
            drift268,
            kquad106,
            drift269,
            kquad107,
            drift270,
            kquad108,
            drift271,
            kquad109,
            drift272,
            sbend79,
            drift273,
            kquad110,
            drift274,
            kquad111,
            drift275,
            sc_lens75,
            #marker("#marker_sc_lens75"),
            sbend80,
            drift276,
            kquad112,
            drift277,
            kquad113,
            drift278,
            sbend81,
            drift279,
            kquad114,
            drift280,
            sbend82,
            drift281,
            sc_lens76,
            #marker("#marker_sc_lens76"),
            ksext47,
            sc_lens77,
            #marker("#marker_sc_lens77"),
            drift282,
            sc_lens78,
            #marker("#marker_sc_lens78"),
            kquad115,
            sc_lens79,
            #marker("#marker_sc_lens79"),
            drift283,
            sbend83,
            drift284,
            ksext48,
            drift285,
            kquad116,
            drift286,
            sbend84,
            sc_lens80,
            #marker("#marker_sc_lens80"),
            drift287,
            ksext49,
            drift288,
            kquad117,
            drift289,
            sbend85,
            drift290,
            ksext50,
            drift291,
            kquad118,
            drift292,
            sbend86,
            drift293,
            ksext51,
            drift294,
            kquad119,
            drift295,
            sbend87,
            drift296,
            ksext52,
            drift297,
            kquad120,
            sc_lens81,
            #marker("#marker_sc_lens81"),
            drift298,
            sbend88,
            drift299,
            ksext53,
            drift300,
            kquad121,
            drift301,
            sbend89,
            drift302,
            ksext54,
            sc_lens82,
            #marker("#marker_sc_lens82"),
            drift303,
            sc_lens83,
            #marker("#marker_sc_lens83"),
            kquad122,
            sc_lens84,
            #marker("#marker_sc_lens84"),
            drift304,
            sbend90,
            drift305,
            ksext55,
            drift306,
            sc_lens85,
            #marker("#marker_sc_lens85"),
            kquad123,
            drift307,
            sbend91,
            drift308,
            ksext56,
            drift309,
            kquad124,
            drift310,
            corrector27,
            drift311,
            sbend92,
            drift312,
            ksext57,
            drift313,
            kquad125,
            drift314,
            corrector28,
            drift315,
            sbend93,
            sc_lens86,
            #marker("#marker_sc_lens86"),
            drift316,
            ksext58,
            drift317,
            kquad126,
            drift318,
            corrector29,
            drift319,
            sbend94,
            drift320,
            ksext59,
            drift321,
            kquad127,
            drift322,
            corrector30,
            drift323,
            sc_lens87,
            #marker("#marker_sc_lens87"),
            sbend95,
            drift324,
            ksext60,
            drift325,
            kquad128,
            drift326,
            corrector31,
            drift327,
            sbend96,
            drift328,
            ksext61,
            drift329,
            kquad129,
            drift330,
            corrector32,
            drift331,
            sbend97,
            sc_lens88,
            #marker("#marker_sc_lens88"),
            drift332,
            sc_lens89,
            #marker("#marker_sc_lens89"),
            ksext62,
            sc_lens90,
            #marker("#marker_sc_lens90"),
            drift333,
            sc_lens91,
            #marker("#marker_sc_lens91"),
            kquad130,
            sc_lens92,
            #marker("#marker_sc_lens92"),
            drift334,
            sc_lens93,
            #marker("#marker_sc_lens93"),
            corrector33,
            drift335,
            sbend98,
            drift336,
            ksext63,
            drift337,
            kquad131,
            drift338,
            corrector34,
            drift339,
            sbend99,
            drift340,
            ksext64,
            drift341,
            kquad132,
            drift342,
            corrector35,
            sc_lens94,
            #marker("#marker_sc_lens94"),
            drift343,
            sc_lens95,
            #marker("#marker_sc_lens95"),
            sbend100,
            drift344,
            sc_lens96,
            #marker("#marker_sc_lens96"),
            ksext65,
            sc_lens97,
            #marker("#marker_sc_lens97"),
            drift345,
            sc_lens98,
            #marker("#marker_sc_lens98"),
            kquad133,
            drift346,
            corrector36,
            drift347,
            sbend101,
            drift348,
            ksext66,
            drift349,
            kquad134,
            drift350,
            corrector37,
            drift351,
            sbend102,
            drift352,
            ksext67,
            drift353,
            kquad135,
            drift354,
            corrector38,
            drift355,
            sbend103,
            drift356,
            ksext68,
            drift357,
            kquad136,
            drift358,
            corrector39,
            drift359,
            sbend104,
            drift360,
            ksext69,
            drift361,
            kquad137,
            drift362,
            sbend105,
            drift363,
            ksext70,
            drift364,
            kquad138,
            drift365,
            sbend106,
            drift366,
            kquad139,
            drift367,
            sc_lens99,
            #marker("#marker_sc_lens99"),
            kquad140,
            sc_lens100,
            #marker("#marker_sc_lens100"),
            drift368,
            sbend107,
            drift369,
            kquad141,
            drift370,
            kquad142,
            drift371,
            sbend108,
            #sc_lens101,
            #marker("#marker_sc_lens101"),
            drift372,
            kquad143,
            drift373,
            kquad144,
            drift374,
            kquad145,
            drift375,
            kquad146,
            drift376,
            kquad147,
            sc_lens102,
            #marker("#marker_sc_lens102"),
            drift377,
            kquad148,
            drift378,
            kquad149,
            drift379,
            sbend109,
            drift380,
            sbend110,
            drift381,
            kquad150,
            drift382,
            kquad151,
            drift383,
            kquad152,
            drift384,
            kquad153,
            drift385,
            kquad154,
            drift386,
            sc_lens103,
            #marker("#marker_sc_lens103"),
            kquad155,
            sc_lens104,
            #marker("#marker_sc_lens104"),
            drift387,
            sc_lens105,
            #marker("#marker_sc_lens105"),
            kquad156,
            drift388,
            sbend111,
            drift389,
            kquad157,
            drift390,
            kquad158,
            drift391,
            sbend112,
            drift392,
            kquad159,
            drift393,
            sc_lens106,
            #marker("#marker_sc_lens106"),
            kquad160,
            drift394,
            sbend113,
            drift395,
            kquad161,
            drift396,
            sc_lens107,
            #marker("#marker_sc_lens107"),
            ksext71,
            sc_lens108,
            #marker("#marker_sc_lens108"),
            drift397,
            sbend114,
            drift398,
            kquad162,
            drift399,
            ksext72,
            drift400,
            sbend115,
            drift401,
            kquad163,
            drift402,
            ksext73,
            drift403,
            sbend116,
            drift404,
            kquad164,
            drift405,
            ksext74,
            drift406,
            sbend117,
            sc_lens109,
            #marker("#marker_sc_lens109"),
            drift407,
            kquad165,
            drift408,
            ksext75,
            sc_lens110,
            #marker("#marker_sc_lens110"),
            drift409,
            sc_lens111,
            #marker("#marker_sc_lens111"),
            sbend118,
            drift410,
            kquad166,
            drift411,
            ksext76,
            drift412,
            sbend119,
            drift413,
            kquad167,
            drift414,
            ksext77,
            drift415,
            sbend120,
            drift416,
            kquad168,
            drift417,
            ksext78,
            drift418,
            sbend121,
            drift419,
            kquad169,
            drift420,
            ksext79,
            drift421,
            sbend122,
            drift422,
            kquad170,
            drift423,
            ksext80,
            drift424,
            sc_lens112,
            #marker("#marker_sc_lens112"),
            sbend123,
            drift425,
            corrector40,
            drift426,
            kquad171,
            drift427,
            ksext81,
            drift428,
            sbend124,
            drift429,
            corrector41,
            drift430,
            kquad172,
            drift431,
            ksext82,
            drift432,
            sbend125,
            sc_lens113,
            #marker("#marker_sc_lens113"),
            drift433,
            sc_lens114,
            #marker("#marker_sc_lens114"),
            corrector42,
            sc_lens115,
            #marker("#marker_sc_lens115"),
            drift434,
            sc_lens116,
            #marker("#marker_sc_lens116"),
            kquad173,
            sc_lens117,
            #marker("#marker_sc_lens117"),
            drift435,
            sc_lens118,
            #marker("#marker_sc_lens118"),
            ksext83,
            drift436,
            sbend126,
            drift437,
            corrector43,
            drift438,
            kquad174,
            drift439,
            ksext84,
            drift440,
            sbend127,
            drift441,
            corrector44,
            drift442,
            kquad175,
            drift443,
            ksext85,
            drift444,
            sbend128,
            drift445,
            corrector45,
            drift446,
            kquad176,
            drift447,
            ksext86,
            drift448,
            sbend129,
            drift449,
            corrector46,
            drift450,
            kquad177,
            drift451,
            ksext87,
            drift452,
            sbend130,
            drift453,
            corrector47,
            drift454,
            kquad178,
            sc_lens119,
            #marker("#marker_sc_lens119"),
            drift455,
            sc_lens120,
            #marker("#marker_sc_lens120"),
            ksext88,
            drift456,
            sbend131,
            drift457,
            corrector48,
            drift458,
            kquad179,
            drift459,
            ksext89,
            drift460,
            sbend132,
            drift461,
            corrector49,
            drift462,
            kquad180,
            drift463,
            ksext90,
            drift464,
            sbend133,
            drift465,
            corrector50,
            drift466,
            kquad181,
            drift467,
            ksext91,
            drift468,
            sbend134,
            drift469,
            corrector51,
            drift470,
            kquad182,
            drift471,
            ksext92,
            drift472,
            sbend135,
            drift473,
            corrector52,
            drift474,
            kquad183,
            drift475,
            ksext93,
            drift476,
            sbend136,
            drift477,
            kquad184,
            drift478,
            ksext94,
            drift479,
            sbend137,
            drift480,
            kquad185,
            drift481,
            sbend138,
            drift482,
            sc_lens121,
            #marker("#marker_sc_lens121"),
            kquad186,
            sc_lens122,
            #marker("#marker_sc_lens122"),
            drift483,
            kquad187,
            drift484,
            kquad188,
            drift485,
            kquad189,
            drift486,
            kquad190,
            drift487,
            sbend139,
            drift488,
            kquad191,
            drift489,
            kquad192,
            drift490,
            kquad193,
            drift491,
            kquad194,
            sc_lens123,
            #marker("#marker_sc_lens123"),
            drift492,
            sc_lens124,
            #marker("#marker_sc_lens124"),
            sbend140,
            drift493,
            kquad195,
            drift494,
            kquad196,
            drift495,
            kquad197,
            drift496,
            kquad198,
            drift497,
            kquad199,
            drift498,
            kquad200,
            drift499,
            kquad201,
            drift500,
            kquad202,
            drift501,
            kquad203,
            drift502,
            kquad204,
            drift503,
            kquad205,
            drift504,
            sbend141,
            drift505,
            kquad206,
            drift506,
            kquad207,
            drift507,
            kquad208,
            drift508,
            kquad209,
            drift509,
            kquad210,
            drift510,
            sbend142,
            drift511,
            kquad211,
            drift512,
            sc_lens125,
            #marker("#marker_sc_lens125"),
            sbend143,
            drift513,
            ksext95,
            drift514,
            kquad212,
            drift515,
            sbend144,
            drift516,
            ksext96,
            drift517,
            kquad213,
            drift518,
            corrector53,
            drift519,
            sbend145,
            drift520,
            ksext97,
            drift521,
            kquad214,
            drift522,
            corrector54,
            drift523,
            sbend146,
            drift524,
            ksext98,
            drift525,
            kquad215,
            drift526,
            corrector55,
            drift527,
            sbend147,
            drift528,
            ksext99,
            drift529,
            kquad216,
            drift530,
            corrector56,
            drift531,
            sbend148,
            drift532,
            ksext100,
            drift533,
            kquad217,
            drift534,
            corrector57,
            drift535,
            sc_lens126,
            #marker("#marker_sc_lens126"),
            sbend149,
            sc_lens127,
            #marker("#marker_sc_lens127"),
            drift536,
            sc_lens128,
            #marker("#marker_sc_lens128"),
            ksext101,
            drift537,
            kquad218,
            drift538,
            corrector58,
            drift539,
            sbend150,
            drift540,
            ksext102,
            drift541,
            kquad219,
            drift542,
            corrector59,
            drift543,
            sbend151,
            drift544,
            ksext103,
            drift545,
            kquad220,
            drift546,
            corrector60,
            drift547,
            sbend152,
            drift548,
            ksext104,
            drift549,
            kquad221,
            drift550,
            corrector61,
            drift551,
            sbend153,
            drift552,
            ksext105,
            drift553,
            kquad222,
            drift554,
            corrector62,
            drift555,
            sbend154,
            sc_lens129,
            #marker("#marker_sc_lens129"),
            drift556,
            sc_lens130,
            #marker("#marker_sc_lens130"),
            ksext106,
            drift557,
            kquad223,
            drift558,
            corrector63,
            drift559,
            sbend155,
            drift560,
            ksext107,
            sc_lens131,
            #marker("#marker_sc_lens131"),
            drift561,
            sc_lens132,
            #marker("#marker_sc_lens132"),
            kquad224,
            sc_lens133,
            #marker("#marker_sc_lens133"),
            drift562,
            sc_lens134,
            #marker("#marker_sc_lens134"),
            corrector64,
            sc_lens135,
            #marker("#marker_sc_lens135"),
            drift563,
            sbend156,
            drift564,
            ksext108,
            drift565,
            sc_lens136,
            #marker("#marker_sc_lens136"),
            kquad225,
            drift566,
            corrector65,
            drift567,
            sbend157,
            drift568,
            ksext109,
            drift569,
            kquad226,
            drift570,
            sc_lens137,
            #marker("#marker_sc_lens137"),
            sbend158,
            drift571,
            ksext110,
            drift572,
            kquad227,
            drift573,
            sbend159,
            drift574,
            ksext111,
            drift575,
            kquad228,
            drift576,
            sbend160,
            drift577,
            ksext112,
            drift578,
            kquad229,
            drift579,
            sc_lens138,
            #marker("#marker_sc_lens138"),
            sbend161,
            sc_lens139,
            #marker("#marker_sc_lens139"),
            drift580,
            sc_lens140,
            #marker("#marker_sc_lens140"),
            ksext113,
            drift581,
            kquad230,
            drift582,
            sbend162,
            drift583,
            ksext114,
            drift584,
            kquad231,
            drift585,
            sbend163,
            drift586,
            ksext115,
            drift587,
            kquad232,
            drift588,
            sbend164,
            drift589,
            ksext116,
            drift590,
            kquad233,
            drift591,
            sbend165,
            drift592,
            ksext117,
            drift593,
            kquad234,
            drift594,
            sbend166,
            sc_lens141,
            #marker("#marker_sc_lens141"),
            drift595,
            ksext118,
            drift596,
            kquad235,
            drift597,
            sbend167,
            drift598,
            kquad236,
            drift599,
            kquad237,
            drift600,
            sbend168,
            drift601,
            kquad238,
            drift602,
            kquad239,
            drift603,
            sbend169,
            drift604,
            kquad240,
            drift605,
            kquad241,
            drift606,
            kquad242,
            drift607,
            kquad243,
            drift608,
            rfca2,
            drift609,
            rfca3,
            drift610,
            rfca4,
            drift611,
            rfca5,
            drift612,
            rfca6,
            drift613,
            rfca7,
            drift614,
            rfca8,
            sc_lens142,
            #marker("#marker_sc_lens142"),
            drift615,
            sc_lens143,
            #marker("#marker_sc_lens143"),
            kquad244,
            sc_lens144,
            #marker("#marker_sc_lens144"),
            drift616,
            sc_lens145,
            #marker("#marker_sc_lens145"),
            kquad245,
            sc_lens146,
            #marker("#marker_sc_lens146"),
            drift617,
            sc_lens147,
            #marker("#marker_sc_lens147"),
            kquad246,
            drift618,
            kquad247,
            drift619,
            sbend170,
            drift620,
            corrector66,
            drift621,
            corrector67,
            drift622,
            corrector68,
            drift623,
            corrector69,
            drift624,
            corrector70,
            drift625,
            corrector71,
            drift626,
            corrector72,
            drift627,
            corrector73,
            drift628,
            corrector74,
            drift629,
            corrector75,
            drift630,
            corrector76,
            drift631,
            corrector77,
            drift632,
            corrector78,
            drift633,
            corrector79,
            drift634,
            corrector80,
            drift635,
            corrector81,
            drift636,
            corrector82,
            drift637,
            corrector83,
            drift638,
            corrector84,
            drift639,
            corrector85,
            drift640,
            sbend171,
            drift641,
            kquad248,
            drift642,
            kquad249,
            drift643,
            kquad250,
            drift644,
            kquad251,
            drift645,
            kquad252,
            drift646,
            kquad253,
            drift647,
            sc_lens148,
            #marker("#marker_sc_lens148"),
            kquad254,
            drift648,
            kquad255,
            drift649,
            sbend172,
            drift650,
            kquad256,
            drift651,
            kquad257,
            drift652,
            sbend173,
            drift653,
            kquad258,
            drift654,
            kquad259,
            drift655,
            sbend174,
            drift656,
            kquad260,
            sc_lens149,
            #marker("#marker_sc_lens149"),
            drift657,
            sc_lens150,
            #marker("#marker_sc_lens150"),
            ksext119,
            drift658,
            sbend175,
            drift659,
            kquad261,
            drift660,
            ksext120,
            drift661,
            sbend176,
            sc_lens151,
            #marker("#marker_sc_lens151"),
            drift662,
            sc_lens152,
            #marker("#marker_sc_lens152"),
            corrector86,
            drift663,
            kquad262,
            sc_lens153,
            #marker("#marker_sc_lens153"),
            drift664,
            sc_lens154,
            #marker("#marker_sc_lens154"),
            ksext121,
            sc_lens155,
            #marker("#marker_sc_lens155"),
            drift665,
            sbend177,
            drift666,
            corrector87,
            drift667,
            kquad263,
            drift668,
            ksext122,
            drift669,
            sbend178,
            drift670,
            corrector88,
            drift671,
            kquad264,
            drift672,
            ksext123,
            drift673,
            sc_lens156,
            #marker("#marker_sc_lens156"),
            sbend179,
            drift674,
            corrector89,
            drift675,
            kquad265,
            drift676,
            ksext124,
            drift677,
            sbend180,
            drift678,
            sc_lens157,
            #marker("#marker_sc_lens157"),
            corrector90,
            sc_lens158,
            #marker("#marker_sc_lens158"),
            drift679,
            kquad266,
            drift680,
            ksext125,
            drift681,
            sbend181,
            sc_lens159,
            #marker("#marker_sc_lens159"),
            drift682,
            sc_lens160,
            #marker("#marker_sc_lens160"),
            corrector91,
            sc_lens161,
            #marker("#marker_sc_lens161"),
            drift683,
            sc_lens162,
            #marker("#marker_sc_lens162"),
            kquad267,
            sc_lens163,
            #marker("#marker_sc_lens163"),
            drift684,
            sc_lens164,
            #marker("#marker_sc_lens164"),
            ksext126,
            sc_lens165,
            #marker("#marker_sc_lens165"),
            drift685,
            sc_lens166,
            #marker("#marker_sc_lens166"),
            sbend182,
            drift686,
            corrector92,
            drift687,
            kquad268,
            drift688,
            ksext127,
            drift689,
            sc_lens167,
            #marker("#marker_sc_lens167"),
            sbend183,
            drift690,
            corrector93,
            drift691,
            kquad269,
            drift692,
            ksext128,
            drift693,
            sbend184,
            drift694,
            corrector94,
            drift695,
            kquad270,
            drift696,
            ksext129,
            drift697,
            sbend185,
            sc_lens168,
            #marker("#marker_sc_lens168"),
            drift698,
            corrector95,
            drift699,
            kquad271,
            drift700,
            ksext130,
            drift701,
            sbend186,
            drift702,
            corrector96,
            drift703,
            kquad272,
            drift704,
            sc_lens169,
            #marker("#marker_sc_lens169"),
            ksext131,
            sc_lens170,
            #marker("#marker_sc_lens170"),
            drift705,
            sbend187,
            drift706,
            corrector97,
            drift707,
            sc_lens171,
            #marker("#marker_sc_lens171"),
            kquad273,
            sc_lens172,
            #marker("#marker_sc_lens172"),
            drift708,
            sc_lens173,
            #marker("#marker_sc_lens173"),
            ksext132,
            sc_lens174,
            #marker("#marker_sc_lens174"),
            drift709,
            sc_lens175,
            #marker("#marker_sc_lens175"),
            sbend188,
            sc_lens176,
            #marker("#marker_sc_lens176"),
            drift710,
            sc_lens177,
            #marker("#marker_sc_lens177"),
            corrector98,
            sc_lens178,
            #marker("#marker_sc_lens178"),
            drift711,
            sc_lens179,
            #marker("#marker_sc_lens179"),
            kquad274,
            sc_lens180,
            #marker("#marker_sc_lens180"),
            drift712,
            sc_lens181,
            #marker("#marker_sc_lens181"),
            ksext133,
            sc_lens182,
            #marker("#marker_sc_lens182"),
            drift713,
            sc_lens183,
            #marker("#marker_sc_lens183"),
            sbend189,
            sc_lens184,
            #marker("#marker_sc_lens184"),
            drift714,
            sc_lens185,
            #marker("#marker_sc_lens185"),
            kquad275,
            sc_lens186,
            #marker("#marker_sc_lens186"),
            drift715,
            sc_lens187,
            #marker("#marker_sc_lens187"),
            ksext134,
            sc_lens188,
            #marker("#marker_sc_lens188"),
            drift716,
            sc_lens189,
            #marker("#marker_sc_lens189"),
            sbend190,
            sc_lens190,
            #marker("#marker_sc_lens190"),
            drift717,
            sc_lens191,
            #marker("#marker_sc_lens191"),
            kquad276,
            sc_lens192,
            #marker("#marker_sc_lens192"),
            drift718,
            sc_lens193,
            #marker("#marker_sc_lens193"),
            ksext135,
            sc_lens194,
            #marker("#marker_sc_lens194"),
            drift719,
            sc_lens195,
            #marker("#marker_sc_lens195"),
            sbend191,
            sc_lens196,
            #marker("#marker_sc_lens196"),
            drift720,
            sc_lens197,
            #marker("#marker_sc_lens197"),
            kquad277,
            sc_lens198,
            #marker("#marker_sc_lens198"),
            drift721,
            sc_lens199,
            #marker("#marker_sc_lens199"),
            ksext136,
            sc_lens200,
            #marker("#marker_sc_lens200"),
            drift722,
            sc_lens201,
            #marker("#marker_sc_lens201"),
            sbend192,
            sc_lens202,
            #marker("#marker_sc_lens202"),
            drift723,
            sc_lens203,
            #marker("#marker_sc_lens203"),
            kquad278,
            sc_lens204,
            #marker("#marker_sc_lens204"),
            drift724,
            sc_lens205,
            #marker("#marker_sc_lens205"),
            ksext137,
            sc_lens206,
            #marker("#marker_sc_lens206"),
            drift725,
            sc_lens207,
            #marker("#marker_sc_lens207"),
            sbend193,
            sc_lens208,
            #marker("#marker_sc_lens208"),
            drift726,
            sc_lens209,
            #marker("#marker_sc_lens209"),
            kquad279,
            sc_lens210,
            #marker("#marker_sc_lens210"),
            drift727,
            sc_lens211,
            #marker("#marker_sc_lens211"),
            ksext138,
            sc_lens212,
            #marker("#marker_sc_lens212"),
            drift728,
            sc_lens213,
            #marker("#marker_sc_lens213"),
            sbend194,
            sc_lens214,
            #marker("#marker_sc_lens214"),
            drift729,
            sc_lens215,
            #marker("#marker_sc_lens215"),
            kquad280,
            sc_lens216,
            #marker("#marker_sc_lens216"),
            drift730,
            sc_lens217,
            #marker("#marker_sc_lens217"),
            ksext139,
            sc_lens218,
            #marker("#marker_sc_lens218"),
            drift731,
            sbend195,
            drift732,
            kquad281,
            sc_lens219,
            #marker("#marker_sc_lens219"),
            drift733,
            sc_lens220,
            #marker("#marker_sc_lens220"),
            ksext140,
            drift734,
            sbend196,
            drift735,
            kquad282,
            drift736,
            ksext141,
            drift737,
            sc_lens221,
            #marker("#marker_sc_lens221"),
            sbend197,
            drift738,
            kquad283,
            drift739,
            ksext142,
            drift740,
            kquad284,
            drift741,
            kquad285,
            drift742,
            sbend198,
            drift743,
            kquad286,
            drift744,
            sbend199,
            drift745,
            kquad287,
            drift746,
            kquad288,
            drift747,
            kquad289,
            drift748,
            sbend200,
            drift749,
            kquad290,
            drift750,
            kquad291,
            drift751,
            sbend201,
            drift752,
            kquad292,
            drift753,
            kquad293,
            drift754,
            drift755,
            drift_crabcvt4,
            drift756,
            drift757,
            sbend202,
            drift758,
            corrector99,
            drift759,
            kquad294,
            drift760,
            kquad295,
            drift761,
            yrotation15,
            translation14,
            sbend203,
            translation15,
            yrotation16,
            drift762,
            yrotation17,
            translation16,
            sbend204,
            translation17,
            yrotation18,
            drift763,
            yrotation19,
            translation18,
            kquad296,
            translation19,
            yrotation20,
            drift764,
            yrotation21,
            translation20,
            kquad297,
            translation21,
            yrotation22,
            drift765,
            yrotation23,
            translation22,
            kquad298,
            translation23,
            yrotation24,
            drift766,
            yrotation25,
            translation24,
            sbend205,
            translation25,
            yrotation26,
            drift767,
            translation26,
            yrotation27,
            sbend206,
            translation27,
            yrotation28,
            drift768,
            translation28,
            yrotation29,
            drift769,
            yrotation30
            
        ])
    return ring
end