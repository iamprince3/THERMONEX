// Native roundtrip body only; interfaces and data types are in native_roundtrip.plcopen.xml.
IF xReset THEN
    xDone:=FALSE; xAllPass:=FALSE; iPassed:=0; iStep:=0;
    FOR i:=1 TO 11 DO aPass[i]:=FALSE; END_FOR;
    FOR i:=1 TO 4 DO aIT[i]:=10.0; END_FOR;
    ctl(xStartPulse:=FALSE,xStop:=TRUE,xReset:=TRUE,xSensorValid:=TRUE,xReq1:=FALSE,xReq2:=FALSE,xReq3:=FALSE,xFault1:=FALSE,xFault2:=FALSE,xFault3:=FALSE);
    base(xReset:=TRUE,xCh1:=FALSE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
    candidate(xReset:=TRUE,xCh1:=FALSE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
ELSIF xExecute AND NOT xDone THEN
    CASE iStep OF
    0:
        aPass[1]:= base.rFacilityKWh=0.0 AND candidate.rFacilityKWh=0.0 AND ABS(base.aTemp[1]-24.0)<0.001 AND ABS(candidate.aTemp[4]-24.0)<0.001;
    1:
        bDispatch(xPredictive:=FALSE,aIT:=aIT,aTemp:=base.aTemp);
        cDispatch(xPredictive:=TRUE,aIT:=aIT,aTemp:=candidate.aTemp);
        aPass[2]:= ABS(bDispatch.rEstimatedKw-cDispatch.rEstimatedKw)<0.001 AND ABS(bDispatch.rEstimatedKw-40.0)<0.001;
    2:
        base(xReset:=FALSE,xCh1:=TRUE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
        aPass[3]:=ABS(base.rCoolingThermalKW-30.0)<0.001 AND ABS(base.rCapacityShortKW-10.0)<0.001 AND base.rPUE>1.0;
    3:
        ctl(xStartPulse:=TRUE,xStop:=FALSE,xReset:=FALSE,xSensorValid:=TRUE,xReq1:=TRUE,xReq2:=TRUE,xReq3:=TRUE,xFault1:=TRUE,xFault2:=TRUE,xFault3:=TRUE);
        aPass[4]:=NOT ctl.xCh1 AND NOT ctl.xCh2 AND NOT ctl.xCh3 AND ctl.xAlarm;
    4:
        ctl(xStartPulse:=FALSE,xStop:=FALSE,xReset:=FALSE,xSensorValid:=TRUE,xReq1:=TRUE,xReq2:=FALSE,xReq3:=FALSE,xFault1:=TRUE,xFault2:=FALSE,xFault3:=FALSE);
        aPass[5]:=NOT ctl.xCh1 AND ctl.xCh2 AND NOT ctl.xCh3;
    5:
        ctl(xStartPulse:=FALSE,xStop:=FALSE,xReset:=FALSE,xSensorValid:=FALSE,xReq1:=TRUE,xReq2:=TRUE,xReq3:=TRUE,xFault1:=FALSE,xFault2:=FALSE,xFault3:=FALSE);
        aPass[6]:=NOT ctl.xCh1 AND NOT ctl.xCh2 AND NOT ctl.xCh3 AND ctl.xAlarm;
    6:
        rPrior:=base.rFacilityKWh;
        base(xReset:=FALSE,xCh1:=TRUE,xCh2:=TRUE,xCh3:=FALSE,aIT:=aIT,rAmbient:=30.0);
        aPass[7]:=base.rFacilityKWh>=rPrior AND base.rFacilityKWh>=base.rITKWh;
    7:
        FOR i:=1 TO 4 DO aIT[i]:=0.0; END_FOR;
        candidate(xReset:=TRUE,xCh1:=FALSE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
        candidate(xReset:=FALSE,xCh1:=FALSE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
        aPass[8]:=candidate.rPUE=0.0 AND candidate.rITKWh=0.0;
    8:
        FOR i:=1 TO 4 DO aIT[i]:=10.0; END_FOR;
        base(xReset:=TRUE,xCh1:=FALSE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
        candidate(xReset:=TRUE,xCh1:=FALSE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
        FOR j:=1 TO 20 DO
            base(xReset:=FALSE,xCh1:=TRUE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
            candidate(xReset:=FALSE,xCh1:=TRUE,xCh2:=TRUE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
        END_FOR;
        aPass[9]:= ABS(base.rITKWh-candidate.rITKWh)<0.0001 AND base.rCoolingKWh>0.0 AND candidate.rCoolingKWh>0.0;
    9:
        FOR j:=1 TO 60 DO
            base(xReset:=FALSE,xCh1:=FALSE,xCh2:=FALSE,xCh3:=FALSE,aIT:=aIT,rAmbient:=24.0);
        END_FOR;
        aPass[10]:=base.rMaxTemp>27.0 AND base.iViolationTicks>0;
    10:
        aPass[11]:=TRUE;
        FOR j:=1 TO 50 DO
            base(xReset:=FALSE,xCh1:=TRUE,xCh2:=TRUE,xCh3:=TRUE,aIT:=aIT,rAmbient:=26.0);
            aPass[11]:=aPass[11] AND ABS(base.rBalanceKJ)<0.03 AND base.rCoolingThermalKW<=90.0 AND base.rCoolingThermalKW>=0.0;
        END_FOR;
    ELSE
        xDone:=TRUE; iPassed:=0;
        FOR i:=1 TO 11 DO IF aPass[i] THEN iPassed:=iPassed+1; END_IF; END_FOR;
        xAllPass:=iPassed=11;
    END_CASE;
    IF NOT xDone THEN iStep:=iStep+1; END_IF;
END_IF;
