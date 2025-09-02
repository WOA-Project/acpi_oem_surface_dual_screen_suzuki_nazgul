Name (PCFG,
  Buffer() {"<?xml version='1.0' encoding='utf-8'?>
<Group id='Main Panel'>
    <PanelName>LS060R1SX03</PanelName>
    <PanelDescription>Sharp Dual DSI Video Mode Panel (1440x2560 24bpp)</PanelDescription>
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
        <StandardTimings1/>
        <StandardTimings2/>
        <StandardTimings3/>
        <StandardTimings4/>
        <StandardTimings5/>
        <StandardTimings6/>
        <StandardTimings7/>
        <SignalTimingInterface/>
    </Group>
    <Group id='Detailed Timing'>
        <HorizontalScreenSizeMM>0x4D</HorizontalScreenSizeMM>
        <VerticalScreenSizeMM>0x8C</VerticalScreenSizeMM>
        <HorizontalVerticalScreenSizeMM>0x00</HorizontalVerticalScreenSizeMM>
    </Group>
    <Group id='Active Timing'>
        <HorizontalActive>1440</HorizontalActive>
        <HorizontalFrontPorch>100</HorizontalFrontPorch>
        <HorizontalBackPorch>32</HorizontalBackPorch>
        <HorizontalSyncPulse>16</HorizontalSyncPulse>
        <HorizontalSyncSkew>0</HorizontalSyncSkew>
        <HorizontalLeftBorder>0</HorizontalLeftBorder>
        <HorizontalRightBorder>0</HorizontalRightBorder>
        <VerticalActive>2560</VerticalActive>
        <VerticalFrontPorch>8</VerticalFrontPorch>
        <VerticalBackPorch>7</VerticalBackPorch>
        <VerticalSyncPulse>1</VerticalSyncPulse>
        <VerticalSyncSkew>0</VerticalSyncSkew>
        <VerticalTopBorder>0</VerticalTopBorder>
        <VerticalBottomBorder>0</VerticalBottomBorder>
        <InvertDataPolarity>False</InvertDataPolarity>
        <InvertVsyncPolairty>False</InvertVsyncPolairty>
        <InvertHsyncPolarity>False</InvertHsyncPolarity>
        <BorderColor>0x0</BorderColor>
    </Group>
    <Group id='Display Interface'>
        <InterfaceType>8</InterfaceType>
        <InterfaceColorFormat>3</InterfaceColorFormat>
    </Group>
    <Group id='DSI Interface'>
        <DSIChannelId>1</DSIChannelId>
        <DSIVirtualId>0</DSIVirtualId>
        <DSIColorFormat>36</DSIColorFormat>
        <DSITrafficMode>1</DSITrafficMode>
        <DSILanes>4</DSILanes>
        <DSIHsaHseAfterVsVe>False</DSIHsaHseAfterVsVe>
        <DSILowPowerModeInHFP>False</DSILowPowerModeInHFP>
        <DSILowPowerModeInHBP>False</DSILowPowerModeInHBP>
        <DSILowPowerModeInHSA>False</DSILowPowerModeInHSA>
        <DSILowPowerModeInBLLPEOF>True</DSILowPowerModeInBLLPEOF>
        <DSILowPowerModeInBLLP>True</DSILowPowerModeInBLLP>
        <DSIRefreshRate>0x3C0000</DSIRefreshRate>
        <DSIPhyDCDCMode>True</DSIPhyDCDCMode>
        <DSIInitMasterTime>32</DSIInitMasterTime>
        <DSIControllerMapping>
            00 01
        </DSIControllerMapping>
    </Group>
    <DSIInitSequence>
        FF 20
        15 FF 10
        15 FB 01
        15 BA 03
        15 E5 01
        15 35 00
        15 BB 03
        15 B0 03
        39 3b 03 08 08 64 9a
        15 FF e0
        15 FB 01
        15 6B 3D
        15 6C 3D
        15 6D 3D
        15 6E 3D
        15 6F 3D
        15 35 02
        15 36 72
        15 37 10
        15 08 C0
        15 FF 10
        05 11 00
        ff a0
        05 29 00
        ff a0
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
        <BacklightType>1</BacklightType>
        <BacklightPmicControlType>2</BacklightPmicControlType>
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
        <Display1Power1Info>DSI_PANEL_MODE_SELECT, 0, 0, 0, 0, TRUE</Display1Power1Info>
    </Group>
</Group>"})

Name (PCF1,
  Buffer() {"<?xml version='1.0' encoding='utf-8'?>
<Group id='Sharp WQHD Command ModePanel'>
    <PanelName>LS060R1SX03</PanelName>
    <PanelDescription>Sharp Dual DSI Command Mode Panel (1440x2560 24bpp)</PanelDescription>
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
        <StandardTimings1/>
        <StandardTimings2/>
        <StandardTimings3/>
        <StandardTimings4/>
        <StandardTimings5/>
        <StandardTimings6/>
        <StandardTimings7/>
        <SignalTimingInterface/>
    </Group>
    <Group id='Detailed Timing'>
        <HorizontalScreenSizeMM>0x4D</HorizontalScreenSizeMM>
        <VerticalScreenSizeMM>0x8C</VerticalScreenSizeMM>
        <HorizontalVerticalScreenSizeMM>0x00</HorizontalVerticalScreenSizeMM>
    </Group>
    <Group id='Active Timing'>
        <HorizontalActive>1440</HorizontalActive>
        <HorizontalFrontPorch>154</HorizontalFrontPorch>
        <HorizontalBackPorch>68</HorizontalBackPorch>
        <HorizontalSyncPulse>32</HorizontalSyncPulse>
        <HorizontalSyncSkew>0</HorizontalSyncSkew>
        <HorizontalLeftBorder>0</HorizontalLeftBorder>
        <HorizontalRightBorder>0</HorizontalRightBorder>
        <VerticalActive>2560</VerticalActive>
        <VerticalFrontPorch>8</VerticalFrontPorch>
        <VerticalBackPorch>7</VerticalBackPorch>
        <VerticalSyncPulse>1</VerticalSyncPulse>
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
        <DisplayRecoveryThreshold>0x3C</DisplayRecoveryThreshold>
    </Group>
    <Group id='DSI Interface'>
        <DSIChannelId>2</DSIChannelId>
        <DSIVirtualId>0</DSIVirtualId>
        <DSIColorFormat>36</DSIColorFormat>
        <DSITrafficMode>1</DSITrafficMode>
        <DSILanes>4</DSILanes>
        <DSIRefreshRate>0x3C0000</DSIRefreshRate>
        <DSICmdSwapInterface>False</DSICmdSwapInterface>
        <DSICmdUsingTrigger>False</DSICmdUsingTrigger>
        <DSITECheckEnable>False</DSITECheckEnable>
        <DSITEUsingDedicatedTEPin>True</DSITEUsingDedicatedTEPin>
        <DSITEvSyncStartPos>2</DSITEvSyncStartPos>
        <DSITEvSyncContinueLines>4000</DSITEvSyncContinueLines>
        <DSITEvSyncStartLineDivisor>4</DSITEvSyncStartLineDivisor>
        <DSITEPercentVariance>0xa0000</DSITEPercentVariance>
        <DSIInitMasterTime>120</DSIInitMasterTime>
        <DSIEnterULPSPowerDown>True</DSIEnterULPSPowerDown>
        <DSIBitClkScalePercent>15</DSIBitClkScalePercent>
        <DSIClockHSForceRequest>1</DSIClockHSForceRequest>
        <DisplayPrimaryFlags>1</DisplayPrimaryFlags>
        <DSIControllerMapping>
            00 01
        </DSIControllerMapping>
   </Group>
    <DSIInitSequence>
        FF 20
        15 FF 10
        15 FB 01
        15 BA 03
        15 E5 01
        15 35 00
        15 BB 10
        15 B0 03
        15 FF 28
        15 7A 06
        15 FB 01
        15 FF 10
        15 FF E0
        15 FB 01
        15 6B 3D
        15 6C 3D
        15 6D 3D
        15 6E 3D
        15 6F 3D
        15 35 02
        15 36 72
        15 37 10
        15 08 C0
        15 FF 24
        15 FB 01
        15 C6 06
        15 FF 10
        05 11 00
        FF 78
        15 51 FF
        15 53 24
        15 FF 10
        05 29 00
        ff 30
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
        <BacklightType>1</BacklightType>
        <BacklightPmicControlType>2</BacklightPmicControlType>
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
        <Display1Power1Info>DSI_PANEL_MODE_SELECT, 0, 0, 0, 0, TRUE</Display1Power1Info>
   </Group>
</Group>"})

Name (PCF2,
  Buffer() {"<?xml version='1.0' encoding='utf-8'?>
<Group id='Main Panel'>
    <PanelName>LS060R1SX03</PanelName>
    <PanelDescription>Sharp Single DSI Video Mode Panel with DSC (1440x2560 24bpp)</PanelDescription>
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
        <StandardTimings1/>
        <StandardTimings2/>
        <StandardTimings3/>
        <StandardTimings4/>
        <StandardTimings5/>
        <StandardTimings6/>
        <StandardTimings7/>
        <SignalTimingInterface/>
    </Group>
    <Group id='Detailed Timing'>
        <HorizontalScreenSizeMM>0x4D</HorizontalScreenSizeMM>
        <VerticalScreenSizeMM>0x8C</VerticalScreenSizeMM>
        <HorizontalVerticalScreenSizeMM>0x00</HorizontalVerticalScreenSizeMM>
    </Group>
    <Group id='Active Timing'>
        <HorizontalActive>1440</HorizontalActive>
        <HorizontalFrontPorch>100</HorizontalFrontPorch>
        <HorizontalBackPorch>32</HorizontalBackPorch>
        <HorizontalSyncPulse>16</HorizontalSyncPulse>
        <HorizontalSyncSkew>0</HorizontalSyncSkew>
        <HorizontalLeftBorder>0</HorizontalLeftBorder>
        <HorizontalRightBorder>0</HorizontalRightBorder>
        <VerticalActive>2560</VerticalActive>
        <VerticalFrontPorch>8</VerticalFrontPorch>
        <VerticalBackPorch>7</VerticalBackPorch>
        <VerticalSyncPulse>1</VerticalSyncPulse>
        <VerticalSyncSkew>0</VerticalSyncSkew>
        <VerticalTopBorder>0</VerticalTopBorder>
        <VerticalBottomBorder>0</VerticalBottomBorder>
        <InvertDataPolarity>False</InvertDataPolarity>
        <InvertVsyncPolairty>False</InvertVsyncPolairty>
        <InvertHsyncPolarity>False</InvertHsyncPolarity>
        <BorderColor>0x0</BorderColor>
    </Group>
    <Group id='Display Interface'>
        <InterfaceType>8</InterfaceType>
        <InterfaceColorFormat>3</InterfaceColorFormat>
    </Group>
    <Group id='DSI Interface'>
        <DSIChannelId>1</DSIChannelId>
        <DSIVirtualId>0</DSIVirtualId>
        <DSIColorFormat>36</DSIColorFormat>
        <DSITrafficMode>1</DSITrafficMode>
        <DSILanes>4</DSILanes>
        <DSIHsaHseAfterVsVe>False</DSIHsaHseAfterVsVe>
        <DSILowPowerModeInHFP>False</DSILowPowerModeInHFP>
        <DSILowPowerModeInHBP>False</DSILowPowerModeInHBP>
        <DSILowPowerModeInHSA>False</DSILowPowerModeInHSA>
        <DSILowPowerModeInBLLPEOF>True</DSILowPowerModeInBLLPEOF>
        <DSILowPowerModeInBLLP>True</DSILowPowerModeInBLLP>
        <DSIRefreshRate>0x3C0000</DSIRefreshRate>
        <DSIPhyDCDCMode>True</DSIPhyDCDCMode>
        <DSIInitMasterTime>32</DSIInitMasterTime>
        <DSIControllerMapping>
            01
        </DSIControllerMapping>
        <DSIDSCEnable>True</DSIDSCEnable>
        <DSIDSCProfileID>7</DSIDSCProfileID>
        <DSIDSCSliceWidth>720</DSIDSCSliceWidth>
        <DSIDSCSliceHeight>16</DSIDSCSliceHeight>
        <DSIDSCMajorVersion>1</DSIDSCMajorVersion>
        <DSIDSCMinorVersion>1</DSIDSCMinorVersion>
        <DSIDSCScrVersion>0</DSIDSCScrVersion>
        <DSIFlags>4</DSIFlags>
    </Group>
    <DSIInitSequence>
        15 ff 10
        15 fb 01
        15 ba 03
        15 e5 01
        15 b0 03
        39 3B 03 08 08 2e 64
        15 ff 28
        15 7a 02
        15 fb 01
        15 ff 10
        15 fb 01
        15 c0 03
        15 bb 03
        15 ff e0
        15 fb 01
        15 6b 3d
        15 6c 3d
        15 6d 3d
        15 6e 3d
        15 6f 3d
        15 35 02
        15 36 72
        15 37 10
        15 08 c0
        15 ff 10
        05 11 00
        ff 64
        05 29 00
        ff 28 00
        07 01 00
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
        <BacklightType>1</BacklightType>
        <BacklightPmicControlType>2</BacklightPmicControlType>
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
        <Display1Power1Info>DSI_PANEL_MODE_SELECT, 1, 0, 0, 0, TRUE</Display1Power1Info>
   </Group>
</Group>"})

Name (PCF3,
  Buffer() {"<?xml version='1.0' encoding='utf-8'?>
<Group id='Sharp WQHD Command ModePanel'>
    <PanelName>LS060R1SX03</PanelName>
    <PanelDescription>Sharp Single DSI Command Mode DSC Panel (1440x2560 24bpp)</PanelDescription>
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
        <StandardTimings1/>
        <StandardTimings2/>
        <StandardTimings3/>
        <StandardTimings4/>
        <StandardTimings5/>
        <StandardTimings6/>
        <StandardTimings7/>
        <SignalTimingInterface/>
    </Group>
    <Group id='Detailed Timing'>
        <HorizontalScreenSizeMM>0x4D</HorizontalScreenSizeMM>
        <VerticalScreenSizeMM>0x8C</VerticalScreenSizeMM>
        <HorizontalVerticalScreenSizeMM>0x00</HorizontalVerticalScreenSizeMM>
    </Group>
    <Group id='Active Timing'>
        <HorizontalActive>1440</HorizontalActive>
        <HorizontalFrontPorch>154</HorizontalFrontPorch>
        <HorizontalBackPorch>68</HorizontalBackPorch>
        <HorizontalSyncPulse>32</HorizontalSyncPulse>
        <HorizontalSyncSkew>0</HorizontalSyncSkew>
        <HorizontalLeftBorder>0</HorizontalLeftBorder>
        <HorizontalRightBorder>0</HorizontalRightBorder>
        <VerticalActive>2560</VerticalActive>
        <VerticalFrontPorch>8</VerticalFrontPorch>
        <VerticalBackPorch>7</VerticalBackPorch>
        <VerticalSyncPulse>1</VerticalSyncPulse>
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
        <DisplayRecoveryThreshold>0x3C</DisplayRecoveryThreshold>
        <DisplayPrimaryFlags>1</DisplayPrimaryFlags>
    </Group>
    <Group id='DSI Interface'>
        <DSIChannelId>2</DSIChannelId>
        <DSIVirtualId>0</DSIVirtualId>
        <DSIColorFormat>36</DSIColorFormat>
        <DSITrafficMode>1</DSITrafficMode>
        <DSILanes>4</DSILanes>
        <DSIRefreshRate>0x3C0000</DSIRefreshRate>
        <DSICmdSwapInterface>False</DSICmdSwapInterface>
        <DSICmdUsingTrigger>False</DSICmdUsingTrigger>
        <DSITECheckEnable>False</DSITECheckEnable>
        <DSITEUsingDedicatedTEPin>True</DSITEUsingDedicatedTEPin>
        <DSITEvSyncStartPos>2</DSITEvSyncStartPos>
        <DSITEvSyncContinueLines>4000</DSITEvSyncContinueLines>
        <DSITEvSyncStartLineDivisor>4</DSITEvSyncStartLineDivisor>
        <DSITEPercentVariance>0xa0000</DSITEPercentVariance>
        <DSIInitMasterTime>120</DSIInitMasterTime>
        <DSIEnterULPSPowerDown>True</DSIEnterULPSPowerDown>
        <DSIBitClkScalePercent>15</DSIBitClkScalePercent>
        <DSIControllerMapping>
            01
        </DSIControllerMapping>
        <DSIDSCEnable>True</DSIDSCEnable>
        <DSIDSCProfileID>7</DSIDSCProfileID>
        <DSIDSCSliceWidth>720</DSIDSCSliceWidth>
        <DSIDSCSliceHeight>16</DSIDSCSliceHeight>
        <DSIDSCMajorVersion>1</DSIDSCMajorVersion>
        <DSIDSCMinorVersion>1</DSIDSCMinorVersion>
        <DSIDSCScrVersion>0</DSIDSCScrVersion>
        <DSIFlags>0x4</DSIFlags>
  </Group>
    <DSIInitSequence>
        15 ff 10
        15 fb 01
        15 ba 03
        15 e5 01
        15 b0 03
        15 ff 28
        15 7a 02
        15 fb 01
        15 ff 10
        15 fb 01
        15 c0 03
        15 bb 10
        15 ff e0
        15 fb 01
        15 6b 3d
        15 6c 3d
        15 6d 3d
        15 6e 3d
        15 6f 3d
        15 35 02
        15 36 72
        15 37 10
        15 08 c0
        15 ff 24
        15 fb 01
        15 c6 06
        15 ff 10
        05 11 00
        ff 64
        05 29 00
        ff 28
        07 01 00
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
        <BacklightType>1</BacklightType>
        <BacklightPmicControlType>2</BacklightPmicControlType>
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
        <Display1Power1Info>DSI_PANEL_MODE_SELECT, 1, 0, 0, 0, TRUE</Display1Power1Info>
    </Group>
</Group>"})

Name (PCF4, Buffer() {"Dummy Placeholder"})

Name (PCF5, Buffer() {"Dummy Placeholder"})

Name (PCF6, Buffer() {"<?xml version='1.0' encoding='utf-8'?>
<PanelName>LS060R1SX03</PanelName>
<PanelDescription>Sharp Dual DSI Command Mode DSC Panel (2160x3840 24bpp)</PanelDescription>
<Group id='Active Timing'>
 <HorizontalActive>2160</HorizontalActive>
 <HorizontalFrontPorch>30</HorizontalFrontPorch>
 <HorizontalBackPorch>100</HorizontalBackPorch>
 <HorizontalSyncPulse>4</HorizontalSyncPulse>
 <HorizontalSyncSkew>0</HorizontalSyncSkew>
 <HorizontalLeftBorder>0</HorizontalLeftBorder>
 <HorizontalRightBorder>0</HorizontalRightBorder>
 <VerticalActive>3840</VerticalActive>
 <VerticalFrontPorch>8</VerticalFrontPorch>
 <VerticalBackPorch>7</VerticalBackPorch>
 <VerticalSyncPulse>1</VerticalSyncPulse>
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
 <DSIRefreshRate>0x3C0000</DSIRefreshRate>
 <DSICmdSwapInterface>False</DSICmdSwapInterface>
 <DSICmdUsingTrigger>False</DSICmdUsingTrigger>
 <DSIDSCEnable>True</DSIDSCEnable>
 <DSIDSCMajor>1</DSIDSCMajor>
 <DSIDSCMinor>1</DSIDSCMinor>
 <DSIDSCScr>0</DSIDSCScr>
 <DSIDSCProfileID>4</DSIDSCProfileID>
 <DSIDSCSliceWidth>1080</DSIDSCSliceWidth>
 <DSIDSCSliceHeight>32</DSIDSCSliceHeight>
 <DSIControllerMapping>
  00 01
 </DSIControllerMapping>
</Group>
<DSIInitSequence>
 39 91 09 20 00 20 02 00 03 1c 04 21 00 0f 03 19 01 97
 39 92 10 f0
 15 90 03
 15 03 01
 39 f0 55 aa 52 08 04
 15 c0 03
 39 f0 55 aa 52 08 07
 15 ef 01
 39 f0 55 aa 52 08 00
 15 b4 01
 15 35 00
 39 f0 55 aa 52 08 01
 39 ff aa 55 a5 80
 15 6f 01
 15 f3 10
 39 ff aa 55 a5 00
 05 11
 ff 78
 05 29
 ff 78
</DSIInitSequence>
<Group id='Connection Configuration'>
  <Display1Reset1Info>DSI_PANEL_RESET, 0, 30</Display1Reset1Info>
  <Display1Power1Info>DSI_PANEL_MODE_SELECT, 0, 0, 0, 0, TRUE</Display1Power1Info>
</Group>
<Group id='Backlight Configuration'>
 <BacklightType>1</BacklightType>
 <BacklightPmicControlType>2</BacklightPmicControlType>
 <BacklightSteps>100</BacklightSteps>
 <AdaptiveBrightnessFeature>1</AdaptiveBrightnessFeature>
 <CABLEnable>True</CABLEnable>
</Group>

"})

Name (PCF7, Buffer() {"<?xml version='1.0' encoding='utf-8'?>
<PanelName>LS060R1SX03</PanelName>
<PanelDescription>Sharp Dual DSI Video Mode Panel with DSC (2160x3840 24bpp)</PanelDescription>
<Group id='Active Timing'>
 <HorizontalActive>2160</HorizontalActive>
 <HorizontalFrontPorch>30</HorizontalFrontPorch>
 <HorizontalBackPorch>100</HorizontalBackPorch>
 <HorizontalSyncPulse>4</HorizontalSyncPulse>
 <HorizontalSyncSkew>0</HorizontalSyncSkew>
 <HorizontalLeftBorder>0</HorizontalLeftBorder>
 <HorizontalRightBorder>0</HorizontalRightBorder>
 <VerticalActive>3840</VerticalActive>
 <VerticalFrontPorch>8</VerticalFrontPorch>
 <VerticalBackPorch>7</VerticalBackPorch>
 <VerticalSyncPulse>1</VerticalSyncPulse>
 <VerticalSyncSkew>0</VerticalSyncSkew>
 <VerticalTopBorder>0</VerticalTopBorder>
 <VerticalBottomBorder>0</VerticalBottomBorder>
 <InvertDataPolarity>False</InvertDataPolarity>
 <InvertVsyncPolairty>False</InvertVsyncPolairty>
 <InvertHsyncPolarity>False</InvertHsyncPolarity>
 <BorderColor>0x0</BorderColor>
</Group>
<Group id='Display Interface'>
 <InterfaceType>8</InterfaceType>
 <InterfaceColorFormat>3</InterfaceColorFormat>
</Group>
<Group id='DSI Interface'>
 <DSIChannelId>1</DSIChannelId>
 <DSIVirtualId>0</DSIVirtualId>
 <DSIColorFormat>36</DSIColorFormat>
 <DSITrafficMode>1</DSITrafficMode>
 <DSIDSCEnable>True</DSIDSCEnable>
 <DSIDSCMajor>1</DSIDSCMajor>
 <DSIDSCMinor>1</DSIDSCMinor>
 <DSIDSCScr>0</DSIDSCScr>
 <DSIDSCProfileID>4</DSIDSCProfileID>
 <DSIDSCSliceWidth>1080</DSIDSCSliceWidth>
 <DSIDSCSliceHeight>32</DSIDSCSliceHeight>
 <DSILanes>4</DSILanes>
   <DSIHsaHseAfterVsVe>False</DSIHsaHseAfterVsVe>
   <DSILowPowerModeInHFP>False</DSILowPowerModeInHFP>
   <DSILowPowerModeInHBP>False</DSILowPowerModeInHBP>
   <DSILowPowerModeInHSA>False</DSILowPowerModeInHSA>
   <DSILowPowerModeInBLLPEOF>True</DSILowPowerModeInBLLPEOF>
   <DSILowPowerModeInBLLP>True</DSILowPowerModeInBLLP>
   <DSIRefreshRate>0x3C0000</DSIRefreshRate>
   <DSIPhyDCDCMode>True</DSIPhyDCDCMode>
   <DSIInitMasterTime>32</DSIInitMasterTime>
 <DSIControllerMapping>
  00 01
 </DSIControllerMapping>
</Group>
<DSIInitSequence>
 39 91 09 20 00 20 02 00 03 1c 04 21 00 0f 03 19 01 97
 39 92 10 f0
 15 90 03
 15 03 01
 39 f0 55 aa 52 08 04
 15 c0 03
 39 f0 55 aa 52 08 07
 15 ef 01
 39 f0 55 aa 52 08 00
 15 b4 10
 15 35 00
 39 f0 55 aa 52 08 01
 39 ff aa 55 a5 80
 15 6f 01
 15 f3 10
 39 ff aa 55 a5 00
 05 11
 ff 78
 05 29
 ff 78
</DSIInitSequence>
<Group id='Connection Configuration'>
  <Display1Reset1Info>DSI_PANEL_RESET, 0, 30</Display1Reset1Info>
  <Display1Power1Info>DSI_PANEL_MODE_SELECT, 0, 0, 0, 0, TRUE</Display1Power1Info>
</Group>
<Group id='Backlight Configuration'>
 <BacklightType>1</BacklightType>
 <BacklightPmicControlType>2</BacklightPmicControlType>
 <BacklightSteps>100</BacklightSteps>
 <AdaptiveBrightnessFeature>1</AdaptiveBrightnessFeature>
 <CABLEnable>True</CABLEnable>
</Group>"})

