// Native roundtrip body only; interfaces and data types are in native_roundtrip.plcopen.xml.
IF xReset THEN
    FOR i:=1 TO 4 DO aTemp[i]:=24.0; END_FOR;
    rITKWh:=0.0; rFacilityKWh:=0.0; rCoolingKWh:=0.0;
    rPUE:=0.0; rBalanceKJ:=0.0; iViolationTicks:=0;
    rMaxTemp:=24.0; rCoolingThermalKW:=0.0; rCapacityShortKW:=0.0;
ELSE
    iOn:=0;
    IF xCh1 THEN iOn:=iOn+1; END_IF;
    IF xCh2 THEN iOn:=iOn+1; END_IF;
    IF xCh3 THEN iOn:=iOn+1; END_IF;
    rITHere:=0.0; rLoad:=0.0;
    FOR i:=1 TO 4 DO
        rITHere:=rITHere+LIMIT(0.0,aIT[i],25.0);
        aLoad[i]:=LIMIT(0.0,aIT[i],25.0)+(rAmbient-aTemp[i])*0.2;
        rLoad:=rLoad+MAX(0.0,aLoad[i]+MAX(0.0,aTemp[i]-24.0)*2.0);
    END_FOR;
    rCoolingThermalKW:=MIN(INT_TO_REAL(iOn)*30.0,rLoad);
    rCapacityShortKW:=MAX(0.0,rLoad-rCoolingThermalKW);
    rBalanceKJ:=0.0; rMaxTemp:=-1000.0;
    FOR i:=1 TO 4 DO
        rCooling:=0.0;
        IF rLoad>0.0 THEN
            rCooling:=rCoolingThermalKW*MAX(0.0,aLoad[i]+MAX(0.0,aTemp[i]-24.0)*2.0)/rLoad;
        END_IF;
        rOld:=aTemp[i];
        aTemp[i]:=rOld+5.0*(aLoad[i]-rCooling)/300.0;
        rBalanceKJ:=rBalanceKJ+300.0*(aTemp[i]-rOld)-5.0*(aLoad[i]-rCooling);
        rMaxTemp:=MAX(rMaxTemp,aTemp[i]);
    END_FOR;
    IF rMaxTemp>27.0 THEN iViolationTicks:=iViolationTicks+1; END_IF;
    rElectrical:=rCoolingThermalKW/3.2+INT_TO_REAL(iOn)*0.6;
    rCoolingKWh:=rCoolingKWh+rElectrical*5.0/3600.0;
    rITKWh:=rITKWh+rITHere*5.0/3600.0;
    rFacilityKWh:=rFacilityKWh+(rITHere+rElectrical+2.0)*5.0/3600.0;
    IF rITKWh>0.0 THEN rPUE:=rFacilityKWh/rITKWh; END_IF;
END_IF;
