* Main Application Entry Point
#INCLUDE 'include/app.h'

SET TALK OFF
SET ECHO OFF
SET SAFETY OFF
SET DELETED ON

LOCAL loApp
loApp = CREATEOBJECT('AppController')
loApp.Run()

* Procedure to initialize environment
PROCEDURE InitEnvironment
    SET CENTURY ON
    SET DATE TO ANSI
    SET EXCLUSIVE OFF
ENDPROC

PROCEDURE Cleanup
    CLOSE DATABASES ALL
    CLEAR ALL
ENDPROC
