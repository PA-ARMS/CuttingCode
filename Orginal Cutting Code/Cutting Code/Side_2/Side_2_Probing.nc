;__________________________________________________________________________________________
;                                 Program Start Setup
;__________________________________________________________________________________________
G21                                  ; Set units to millimeters
G90                                  ; Set absolute positioning
G54                                  ; Start in G54 coordinate system
$H                                   ; Home machine

;__________________________________________________________________________________________
;                                 Spindle Startup Sequence
;__________________________________________________________________________________________
M3 S5000                             ; Start spindle at 5000 RPM
G4 P5                                ; Wait 5 seconds for spindle to reach speed
S8000                                ; Increase to 8000 RPM
G4 P2                                ; Wait 2 seconds
S5000                                ; Decrease to 5000 RPM
G4 P2                                ; Wait 2 seconds

;__________________________________________________________________________________________
;                                   Y-Axis Probing
;__________________________________________________________________________________________
G0 X-26.008 Y-27.000                 ; Move to probing start position
G4 P1                                ; Brief pause to ensure position
G0 Z-33.0                            ; Lower to probe height
G4 P1                                ; Brief pause before probe
G55                                  ; Switch to G55 for probing
G38.3 Y20 F30                        ; Probe Y axis
G20                                  ; Switch to inches for offset
G10 L5 P2 Y-0.5208                  ; Set Y offset in G55 (-13.229 mm)
G54                                  ; Switch back to G54
G21                                  ; Switch back to millimeters
G4 P1                                ; Ensure unit change is processed
G0 Z-0.5                             ; Move Z Axis to Safe Location
G4 P1                                ; Delay for 1 Second
G0 X-5 Y-5                           ; Move X and Y Axis to Safe Location

;__________________________________________________________________________________________
;                                   X-Axis Probing
;__________________________________________________________________________________________
G0 X-10.503 Y-7.335                  ; Move to probing location for X axis
G4 P1                                ; Brief pause to ensure position
G0 Z-33.0                            ; Lower to probe height
G4 P1                                ; Brief pause before probe
G55                                  ; Switch to G55 for probing
G38.3 X-20 F30                       ; Probe X axis (absolute position)
G20                                  ; Switch to inches for offset
G10 L5 P2 X0.5207                   ; Set X offset in G55 (13.225 mm)
G54                                  ; Switch back to G54
G21                                  ; Switch back to millimeters
G4 P1                                ; Ensure unit change is processed
G0 Z-0.5                             ; Move Z Axis to Safe Location
G4 P1                                ; Delay for 1 Second
G0 X-5 Y-5                           ; Move X and Y Axis to Safe Location

;__________________________________________________________________________________________
;                                   Z-Axis Probing
;__________________________________________________________________________________________
G0 X-20.168 Y-13.500                 ; Move to probing location for Z axis
G4 P1                                ; Brief pause to ensure position
G0 Z-26.0                            ; Lower to probe height
G4 P1                                ; Brief pause before probe
G55                                  ; Switch to G55 for probing
G38.3 Z-20 F30                       ; Probe Z axis (absolute position)
G20                                  ; Switch to inches for offset
G10 L5 P2 Z0.6880                   ; Set Z offset in G55 (17.475 mm)
G54                                  ; Switch back to G54
G21                                  ; Switch back to millimeters
G4 P1                                ; Ensure unit change is processed

;__________________________________________________________________________________________
;                                   Move To G55 Home Position
;__________________________________________________________________________________________
G0 Z-0.5                             ; Raise Z to higher safe height
G4 P1                                ; Brief pause between movements
G0 X-5 Y-5                           ; Move to safe XY position
G4 P1                                ; Brief pause before Moving to new Home Position

G55                                  ; Switch to new work orgin 
G0 X0 Y0                             ; Ending at new home position for milling opperations 

;__________________________________________________________________________________________
;                                   End of Program
;__________________________________________________________________________________________
M5                                   ; Stop spindle
M30                                  ; Program end and rewind