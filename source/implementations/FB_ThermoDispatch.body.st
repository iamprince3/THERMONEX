// Native roundtrip body only; interfaces and data types are in native_roundtrip.plcopen.xml.
rEstimatedKw := 0.0; rMaxTemp := aTemp[1];
FOR i:=1 TO 4 DO
    rEstimatedKw:=rEstimatedKw+LIMIT(0.0,aIT[i],25.0);
    rMaxTemp:=MAX(rMaxTemp,aTemp[i]);
END_FOR;
rForecast:=rMaxTemp + (rEstimatedKw/4.0)*30.0/300.0;
iStages:=0;
IF xPredictive THEN
    IF rForecast>25.0 OR rMaxTemp > 24.5 THEN iStages:=1; END_IF;
    IF rEstimatedKw>30.0 AND rForecast>25.0 THEN iStages:=2; END_IF;
    IF rEstimatedKw>60.0 AND rForecast>25.0 THEN iStages:=3; END_IF;
ELSE
    IF rMaxTemp>24.5 THEN iStages:=1; END_IF;
    IF rMaxTemp>26.0 THEN iStages:=2; END_IF;
    IF rMaxTemp>27.0 THEN iStages:=3; END_IF;
END_IF;
