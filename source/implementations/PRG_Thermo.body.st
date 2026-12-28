// Native roundtrip body only; interfaces and data types are in native_roundtrip.plcopen.xml.
xStartPulse:=xStart AND NOT xPrevStart;
xPrevStart:=xStart;
baseDispatch(xPredictive:=FALSE,aIT:=aIT,aTemp:=base.aTemp);
candidateDispatch(xPredictive:=TRUE,aIT:=aIT,aTemp:=candidate.aTemp);
baseControl(xStartPulse:=xStartPulse,xStop:=xStop,xReset:=xReset,
  xSensorValid:=xSensorValid,xReq1:=baseDispatch.iStages>=1,
  xReq2:=baseDispatch.iStages>=2,xReq3:=baseDispatch.iStages>=3,
  xFault1:=xFault1,xFault2:=xFault2,xFault3:=xFault3);
candidateControl(xStartPulse:=xStartPulse,xStop:=xStop,xReset:=xReset,
  xSensorValid:=xSensorValid,xReq1:=candidateDispatch.iStages>=1,
  xReq2:=candidateDispatch.iStages>=2,xReq3:=candidateDispatch.iStages>=3,
  xFault1:=xFault1,xFault2:=xFault2,xFault3:=xFault3);
base(xReset:=xReset,xCh1:=baseControl.xCh1,xCh2:=baseControl.xCh2,xCh3:=baseControl.xCh3,aIT:=aIT,rAmbient:=rAmbient);
candidate(xReset:=xReset,xCh1:=candidateControl.xCh1,xCh2:=candidateControl.xCh2,xCh3:=candidateControl.xCh3,aIT:=aIT,rAmbient:=rAmbient);
rSavingsPct:=0.0;
IF base.rCoolingKWh>0.0 THEN
    rSavingsPct:=100.0*(base.rCoolingKWh-candidate.rCoolingKWh)/base.rCoolingKWh;
END_IF;
tests(xReset:=xResetTests,xExecute:=xRunTests);
