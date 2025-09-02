Name (PCFG,
  Buffer() {"<?xml version='1.0' encoding='utf-8'?>
<Group id='Main Panel'>
  <PanelName>S6E3HA3X01</PanelName>
  <PanelDescription>S6e3ha3 Dual DSI Command Mode Panel (1440x2560 24bpp)</PanelDescription>
  <Group id='EDID Configuration'>
    <ManufactureID>0xAF0D</ManufactureID>
    <ProductCode>0x01C2</ProductCode>
    <SerialNumber>0x000000</SerialNumber>
    <WeekofManufacture>0x09</WeekofManufacture>
    <YearofManufacture>0x13</YearofManufacture>
    <EDIDVersion>1</EDIDVersion>
    <EDIDRevision>3</EDIDRevision>
    <VideoInputDefinition>0x80</VideoInputDefinition>
    <HorizontalScreenSize>0x07</HorizontalScreenSize>
    <VerticalScreenSize>0x0d</VerticalScreenSize>
    <DisplayTransferCharacteristics>0x78</DisplayTransferCharacteristics>
    <FeatureSupport>0x0</FeatureSupport>
    <Red.GreenBits>0x0</Red.GreenBits>
    <Blue.WhiteBits>0x0</Blue.WhiteBits>
    <RedX>0x0</RedX>
    <RedY>0x0</RedY>
    <GreenX>0x0</GreenX>
    <GreenY>0x0</GreenY>
    <BlueX>0x0</BlueX>
    <BlueY>0x0</BlueY>
    <WhiteX>0x0</WhiteX>
    <WhiteY>0x0</WhiteY>
    <EstablishedTimingsI>0x0</EstablishedTimingsI>
    <EstablishedTimingsII>0x0</EstablishedTimingsII>
    <ManufacturesTiming>0x0</ManufacturesTiming>
    <StandardTimings1 />
    <StandardTimings2 />
    <StandardTimings3 />
    <StandardTimings4 />
    <StandardTimings5 />
    <StandardTimings6 />
    <StandardTimings7 />
    <SignalTimingInterface />
  </Group>
  <Group id='Detailed Timing'>
    <HorizontalScreenSizeMM>0x4D</HorizontalScreenSizeMM>
    <VerticalScreenSizeMM>0x8C</VerticalScreenSizeMM>
    <HorizontalVerticalScreenSizeMM>0x00</HorizontalVerticalScreenSizeMM>
  </Group>
  <Group id='Active Timing'>
    <HorizontalActive>1440</HorizontalActive>
    <HorizontalFrontPorch>100</HorizontalFrontPorch>
    <HorizontalBackPorch>100</HorizontalBackPorch>
    <HorizontalSyncPulse>40</HorizontalSyncPulse>
    <HorizontalSyncSkew>0</HorizontalSyncSkew>
    <HorizontalLeftBorder>0</HorizontalLeftBorder>
    <HorizontalRightBorder>0</HorizontalRightBorder>
    <VerticalActive>2560</VerticalActive>
    <VerticalFrontPorch>30</VerticalFrontPorch>
    <VerticalBackPorch>31</VerticalBackPorch>
    <VerticalSyncPulse>8</VerticalSyncPulse>
    <VerticalSyncSkew>0</VerticalSyncSkew>
    <VerticalTopBorder>0</VerticalTopBorder>
    <VerticalBottomBorder>0</VerticalBottomBorder>
    <InvertDataPolarity>False</InvertDataPolarity>
    <InvertVsyncPolairty>False</InvertVsyncPolairty>
    <InvertHsyncPolarity>False</InvertHsyncPolarity>
    <BorderColor>0x0</BorderColor>
  </Group>
  <Group id='Display Interface'>
    <InterfaceType>9</InterfaceType>
    <InterfaceColorFormat>3</InterfaceColorFormat>
  </Group>
  <Group id='DSI Interface'>
    <DSIChannelId>2</DSIChannelId>
    <DSIVirtualId>0</DSIVirtualId>
    <DSIColorFormat>36</DSIColorFormat>
    <DSITrafficMode>1</DSITrafficMode>
    <DSILanes>4</DSILanes>
    <DSILP11AtInit>True</DSILP11AtInit>
    <DSILowPowerModeInBLLPEOF units='Bool'>True</DSILowPowerModeInBLLPEOF>
    <DSILowPowerModeInBLLP units='Bool'>True</DSILowPowerModeInBLLP>
    <DSIRefreshRate>0x3C0000</DSIRefreshRate>
    <DSICmdSwapInterface>False</DSICmdSwapInterface>
    <DSICmdUsingTrigger>False</DSICmdUsingTrigger>
    <DSIEnableAutoRefresh>True</DSIEnableAutoRefresh>
    <DSIAutoRefreshFrameNumDiv>1</DSIAutoRefreshFrameNumDiv>
    <DSIClockHSForceRequest>1</DSIClockHSForceRequest>
    <DSIInitMasterTime>32</DSIInitMasterTime>
    <DSIControllerMapping>
      00 01
    </DSIControllerMapping>
  </Group>
  <DSIInitSequence>
    FF 20
    05 11 00
    FF A0
    39 2A 00 00 05 9F
    39 2B 00 00 09 FF
    39 F0 5A 5A
    39 B0 10
    39 B5 A0
    39 C4 03
    39 F6 42 57 37 00 AA CC D0 00 00
    39 F9 03
    39 C2 00 00 D8 D8 00 80 2B 05 08 0E 07 0B 05 0D 0A 15 13 20 1E
    39 F0 A5 A5
    FF A0
    39 35 00
    39 53 20
    39 51 60
    05 29 00
    FF A0
  </DSIInitSequence>
  <DSITermSequence>
    05 28 00
    FF 20
    05 10 00
    FF 80
  </DSITermSequence>
  <DSIStatusSequence>
    06 0a 9c
  </DSIStatusSequence>
  <Group id='Backlight Configuration'>
    <BacklightType>3</BacklightType>
    <BacklightPMICBankSelect>3</BacklightPMICBankSelect>
    <BacklightPMICPWMFrequency>800000</BacklightPMICPWMFrequency>
    <BacklightSteps>100</BacklightSteps>
    <BacklightDefault>80</BacklightDefault>
    <BacklightLowPower>40</BacklightLowPower>
    <PMIPowerPmicNum>1</PMIPowerPmicNum>
    <PMIPowerPmicModel>21</PMIPowerPmicModel>
    <PMIPowerConfig>1</PMIPowerConfig>
    <AdaptiveBrightnessFeature>1</AdaptiveBrightnessFeature>
    <CABLEnable>True</CABLEnable>
  </Group>
  <Group id='Connection Configuration'>
    <Display1Reset1Info>DSI_PANEL_RESET, 0, 30</Display1Reset1Info>
  </Group>
</Group>"})

