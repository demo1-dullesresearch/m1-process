/* cap input rows for the captured run */
options obs=100;

/* the repo's autoexec defines %chckpt as a checkpoint hook for the external pysas converter; here it is a no-op */
%macro chckpt(mode);
%mend;

/* small mock of data/cust_data.sas7bdat (24 rows, same column names), so the bundle is self-contained */
options dlcreatedir;
libname loc 'data';
data loc.cust_data;
  length acc_id 8 var11 $12;
  do acc_id=1 to 24;
    var9_h1=(mod(acc_id,3)=0); var9_h2=0; var9_h3=0; var9_h4=(acc_id=5); var9_h5=0; var9_h6=0;
    var10_h1=acc_id*10; var10_h2=acc_id*5; var10_h3=0; var10_h4=acc_id; var10_h5=0; var10_h6=2000*(acc_id=7);
    var4_h1=mod(acc_id,4); var4_h2=mod(acc_id,2); var4_h3=(acc_id>20);
    var5=acc_id*600-50*(acc_id=3); var7=mod(acc_id,12)-1; var6=mod(acc_id,6)-(acc_id=2);
    var2=mod(acc_id,5)-(acc_id=4); var3=acc_id*30; var8=mod(acc_id,3);
    if mod(acc_id,4)=0 then var11='SELFEMPLOYED';
    else if mod(acc_id,4)=1 then var11='SELF';
    else var11='OTHR';
    output;
  end;
run;
