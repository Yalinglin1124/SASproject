option nocenter linesize=256 pagesize=3200 mprint mlogic ; ;             
                                                                         
libname in '.' ;                                        
libname out '.';                               
libname out1 '.' ;

*==========================* ;
*=====1.Cluster Variables=======* ;
*==========================* ;

data CoarseRanked ;
set out1.all_base ; 

if CURR_INT_12<=0 then RCURR_INT_12=0 ;
else if CURR_INT_12<=8.9 then RCURR_INT_12=1 ;
else if CURR_INT_12>8.9 then RCURR_INT_12=2 ;

if MTHEND_BAL_12<=90011 then RMTHEND_BAL_12=0 ;
else if MTHEND_BAL_12>90011 then RMTHEND_BAL_12=1 ;

if MTHEND_INTBAL_12<=0 then RMTHEND_INTBAL_12=0 ;
else if MTHEND_INTBAL_12<1900 then RMTHEND_INTBAL_12=1 ;
else if MTHEND_INTBAL_12>=1900 then RMTHEND_INTBAL_12=2 ;

if MTHEND_PEN_12<=0 then RMTHEND_PEN_12=0 ;
else if MTHEND_PEN_12>0 then RMTHEND_PEN_12=1 ;

if MTHEND_FEE_12<=0 then RMTHEND_FEE_12=0 ;
else if MTHEND_FEE_12>0 then RMTHEND_FEE_12=1 ;

if ratio_bal_loan12<0.418 then Rratio_bal_loan12=0 ;
else if 0.418<=ratio_bal_loan12<0.71 then Rratio_bal_loan12=1 ;
else if 0.71<=ratio_bal_loan12 then Rratio_bal_loan12=2 ;

if BAL_Dec_Nov<0 then RBAL_Dec_Nov=0 ;
else if BAL_Dec_Nov>=0 then RBAL_Dec_Nov=1 ;

if INTBALavg_6M<=0 then RINTBALavg_6M=0 ;
else if 0<INTBALavg_6M<=500 then RINTBALavg_6M=1 ;
else if INTBALavg_6M>500 then RINTBALavg_6M=2 ;

if INTBAL_Dec_Nov<=0 then RINTBAL_Dec_Nov=0 ;
else if INTBAL_Dec_Nov>0 then RINTBAL_Dec_Nov=1 ;

if INTBAL_Nov_Oct<=0 then RINTBAL_Nov_Oct=0 ;
else if INTBAL_Nov_Oct>0 then RINTBAL_Nov_Oct=1 ;

if DLINavg_6M<=0  then RDLINavg_6M=0 ;  
else if 0<DLINavg_6M<30  then RDLINavg_6M=1 ;  
else if DLINavg_6M>=30  then RDLINavg_6M=2 ;  

if DLIN_Dec_Nov<0  then RDLIN_Dec_Nov=0 ;  
else if DLIN_Dec_Nov=0  then RDLIN_Dec_Nov=1 ;  
else if DLIN_Dec_Nov>0  then RDLIN_Dec_Nov=2 ;  

if ratio_bal_loan_Dec_Nov<-0.018  then Rratio_bal_loan_Dec_Nov=0 ; 
else if -0.018<=ratio_bal_loan_Dec_Nov<-0.0146  then Rratio_bal_loan_Dec_Nov=1 ; 
else if -0.0146<=ratio_bal_loan_Dec_Nov then Rratio_bal_loan_Dec_Nov=2 ; 

if ratio_bal_loan_Nov_Oct<-0.018  then Rratio_bal_loan_Nov_Oct=0 ; 
else if -0.018<=ratio_bal_loan_Nov_Oct<-0.0146  then Rratio_bal_loan_Nov_Oct=1 ; 
else if -0.0146<=ratio_bal_loan_Nov_Oct then Rratio_bal_loan_Nov_Oct=2 ; 

if ratio_paid_balavg_6M<0.027 then Rratio_paid_balavg_6M=0 ; 
else if 0.027<=ratio_paid_balavg_6M<0.05 then Rratio_paid_balavg_6M=1 ; 
else if 0.05<=ratio_paid_balavg_6M then Rratio_paid_balavg_6M=2 ; 

if ratio_paid_balavg_12M<-0.04 then Rratio_paid_balavg_12M=0 ; 
else if -0.04<=ratio_paid_balavg_12M<0.035 then Rratio_paid_balavg_12M=1 ; 
else if 0.035<=ratio_paid_balavg_12M then Rratio_paid_balavg_12M=2 ; 

if ratio_paid_bal_Nov_Oct<0 then Rratio_paid_bal_Nov_Oct=0 ; 
else if ratio_paid_bal_Nov_Oct=0 then Rratio_paid_bal_Nov_Oct=1 ; 
else if ratio_paid_bal_Nov_Oct>0 then Rratio_paid_bal_Nov_Oct=2 ; 

if Dlin_24<=2 then RDlin_24=0 ; 
else if 2<Dlin_24<=5 then RDlin_24=1 ; 
else if Dlin_24=6 then RDlin_24=2 ; 
else if Dlin_24>=7 then RDlin_24=3 ; 

if PAID_REPAY_13=0 then RPAID_REPAY_13=0 ; 
else if PAID_REPAY_13 in (1,2) then RPAID_REPAY_13=1 ; 
else if PAID_REPAY_13>=3 then RPAID_REPAY_13=2 ; 

if CHRVA100<=21 then RCHRVA100=0 ; 
else if 21<CHRVA100<=34 then RCHRVA100=1 ; 
else if 34<CHRVA100 then RCHRVA100=2 ; 

if CHRVA210=-9999999  then RCHRVA210=0 ; 
else if CHRVA210=0  then RCHRVA210=1 ; 
else if CHRVA210>0  then RCHRVA210=2 ; 

if CHRVA260=0  then RCHRVA260=0 ; 
else if 0<CHRVA260<=2  then RCHRVA260=1 ; 
else if CHRVA260>2  then RCHRVA260=2 ; 

if CHRVA264=0  then RCHRVA264=0 ; 
else if 0<CHRVA264<=6  then RCHRVA264=1 ; 
else if 6<CHRVA264  then RCHRVA264=2 ; 

if CHRVA331=0  then RCHRVA331=0 ; 
else if 0<CHRVA331<=7  then RCHRVA331=1 ; 
else if 7<CHRVA331<=10  then RCHRVA331=2 ; 
else if CHRVA331>=11  then RCHRVA331=3 ; 

if CHRVA340<=95 then RCHRVA340=0 ; 
else if 95<CHRVA340<=98 then RCHRVA340=1 ; 
else if 98<CHRVA340 then RCHRVA340=2 ; 

if CHRVA345<=66  then RCHRVA345=0 ; 
else if 66<CHRVA345<=81  then RCHRVA345=1 ; 
else if 81<CHRVA345  then RCHRVA345=2 ; 

if CHRVA540Z=0  then RCHRVA540Z=0 ; 
else if CHRVA540Z=1  then RCHRVA540Z=1 ; 
else if CHRVA540Z>=2  then RCHRVA540Z=2 ; 

if CHRVA941Y=0  then RCHRVA941Y=0 ; 
else if CHRVA941Y in (1,2,3) then RCHRVA941Y=1 ; 
else if CHRVA941Y>=4  then RCHRVA941Y=2 ; 

if CHRVA1017<=18 then RCHRVA1017=0 ; 
else if 18<CHRVA1017<=39 then RCHRVA1017=1 ; 
else if 39<CHRVA1017 then RCHRVA1017=2 ; 

if CHRVA1040=-9999999 then RCHRVA1040=0 ; 
else if 0<=CHRVA1040<0.56 then RCHRVA1040=1 ; 
else if 0.56<=CHRVA1040<=0.68 then RCHRVA1040=2 ; 
else if 0.68<CHRVA1040 then RCHRVA1040=3 ; 

if BU2=0  then RBU2=0 ; 
else if 1<=BU2<=3  then RBU2=1 ; 
else if 3<BU2<=5  then RBU2=2 ; 
else if 5<BU2  then RBU2=3 ; 

if BU29=0  then RBU29=0 ; 
else if BU29=1  then RBU29=1 ; 
else if 1<BU29  then RBU29=2 ; 


if BU56=0 then RBU56=0 ; 
else if BU56=1 then RBU56=1 ; 
else if 1<BU56 then RBU56=2 ; 
run ;

data devbase ;
set out1.devbase ;
keep acc_no data_ymd_12 ;

proc sort data=devbase ; by data_ymd_12 acc_no ;
proc sort data=CoarseRanked ; by data_ymd_12 acc_no ;

data CoarseRanked_devbase CoarseRanked_intimevalbase;
merge devbase(in=a) CoarseRanked(in=b) ;
by data_ymd_12 acc_no ;
if a then output CoarseRanked_devbase;
else output CoarseRanked_intimevalbase;
run ;

*==========================================* ;
*===== 2. calculate WOE, IV, Bad_rate in each bucket ===* ;
*==========================================* ;

*-----2. calculate WOE, IV, Bad_rate in each bucket-----* ;

%macro FindTotalBads;
proc means data = out1.DevBase(keep = perform);
var  perform;
output out = BadsCount(rename = (_freq_ = TotalPop)) SUM(perform) = NoofBads; 
run;
%mend FindTotalBads;

%FindTotalBads;

data BadsCount;
set BadsCount;
call symput("TotalPop",TotalPop);       
call symput("NoofBads",NoofBads);
run;

%put &TotalPop;   
%put &NoofBads;  
%let NoofGoods   = %eval(&TotalPop - &NoofBads);


%macro MakeBinsC(Varname);

data CoarseRanked(keep=RankVar &varname perform) ;
set CoarseRanked_devbase ;
RankVar=R&varname ;
run ; 

proc summary SUM data = CoarseRanked nway;
class RankVar;
var  &Varname perform;
output out = &varname (rename = (_freq_ = TotalinBand) Drop = _Type_ ) MIN(&Varname) = Low MAX(&Varname) = High SUM(perform) = BandNoofBads; 
run;

data &varname(drop = Low High rename=(tempLow = Low tempHigh=High));
set &varname;
length tempLow $32.;
length tempHigh $32.;
tempLow = Low||"";
tempHigh = High||"";
run;

data &varname ;
set &varname ;
length var $32 ;
var = "&varname" ;
retain cumm_infoval 0; 
TP = TotalinBand*100/&TotalPop;
BandNoofGoods = TotalinBand - BandNoofBads;
GP = BandNoofGoods*100/&NoofGoods;
BP = BandNoofBads*100/&NoofBads;
if gp*bp ne 0 then WoE = log((BandNoofGoods/&NoofGoods)/(BandNoofBads/&NoofBads));
			  else if gp = 0 then WoE = 0 ; else WoE = 0 ;
InfovalBand = (gp - bp)*WoE;
*WoeRound = floor(WoE*10);
cumm_Infoval + InfovalBand;
BadRate = BandNoofBads*100/TotalinBand;
*BadRateRound = floor(BadRate/5);
run;

proc means data = &varname;
var  InfovalBand;
output out = inf&varname SUM(InfovalBand) = Infoval; 
run;

data inf&varname(drop = _type_ _freq_);
set inf&varname;
length var $32;
var = "&varname";
run;
%mend MakeBinsC;


%MakeBinsC(CURR_INT_12);
%MakeBinsC(CHRVA100);
