@echo off
del *.aml *.dsl

call :build 8998_MTP
call :build 8098_HDK

goto :eof

:build
mkdir tmp
xcopy /cheriky ..\common\* .\tmp\
xcopy /cheriky ..\8998_MTP\* .\tmp\
xcopy /cheriky ..\%1\* .\tmp\
cd tmp
..\asl.exe DSDT.asl
xcopy /cheriky DSDT.aml ..\DSDT_%1.aml*
del DSDT.aml
cd ..
rmdir /Q /S tmp
iasl -d DSDT_%1.aml
exit /b