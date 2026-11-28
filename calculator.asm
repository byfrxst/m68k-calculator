            ; ==============================
            ; Vector Initialization
            ; ==============================

            org     $0
vector_000  dc.l    $ffb500
vector_001  dc.l    Main

            ; ==============================
            ; Main Program
            ; ==============================

            org     $500

Main        ; Display the following message: "Enter an expression:"
            ; (The message is displayed in the top left-hand corner.)
            movea.l #sInput,a0
            clr.b d1
            clr.b d2
            jsr Print

            ; Get the user expression.
            ; (The string is stored in the memory location sBuffer.)
            ; (It is displayed two lines below the previous message.)
            movea.l #sBuffer,a0
            addq.b #2,d2
            move.l #60000,d3
            move.l #8000,d4
            jsr GetInput

            ; Remove spaces.
            jsr RemoveSpace

            ; Display the following message (two lines below): "Result:"
            movea.l #sResult,a0
            addq.b #2,d2
            jsr Print

            ; Increment the line number by 2.
            addq.b #2,d2

            ; Calculate the result (result -> D0.L).
            ; If error, branch to \error.
            movea.l #sBuffer,a0
            jsr GetExpr
            bne \error
            
\noError    ; No error occurs.
            ; Convert the integer result into a string.
            ; The string is stored in the address sBuffer (A0 = sBuffer).
            jsr Itoa

            ; Display the result and exit.
            jsr Print
            bra \quit

\error      ; An error occurs.
            ; Display an error message.
            movea.l #sError,a0
            jsr Print

\quit       ; Breakpoint.
            illegal



            ; ==============================
            ; Subroutines
            ; ==============================


Atoui       ; Save registers on the stack.
            movem.l d1/a0,-(a7)

            ; Initialize the output variable to 0.
            clr.l   d0

            ; Initialize the conversion variable to 0.
            clr.l   d1

\loop       ; Copy the current character into D1.
            ; Then A0 points to the next character (postincrement mode).
            move.b  (a0)+,d1

            ; If the copied character is null,
            ; branch to \quit (end of string).
            beq     \quit

            ; Otherwise, the character is converted into an integer.
            subi.b  #'0',d1

            ; Shift the output variable to the left (x10),
            ; and add the integer value.
            mulu.w  #10,d0
            add.l   d1,d0

            ; Next character.
            bra     \loop

\quit       ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d1/a0
            rts

PrintChar 	incbin  "PrintChar.bin"



RemoveSpace ; Save registers on the stack.
             movem.l d0/a0/a1,-(a7)

            ; A1 points to the destination string.
            ; (Destination string = Source string)
            movea.l a0,a1

\loop       ; Load a character of the string into D0 and increment A0.
            move.b  (a0)+,d0

            ; If the character is a space, branch to \loop.
            cmpi.b  #' ',d0
            beq     \loop

            ; Otherwise, the character is copied into the destination string
            ; and the destination pointer is incremented.
            ; If the character that has just been copied is not null,
            ; branch to \loop.
            move.b  d0,(a1)+
            bne     \loop

\quit       ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d0/a0/a1
            rts

IsCharError ; Save registers on the stack.
            movem.l d0/a0,-(a7)

\loop       ; Load a character of the string into D0 and increment A0.
            ; If the character is null, return false (no error).
            move.b  (a0)+,d0
            beq     \false

            ; Compare the character to the '0' character.
            ; If it is lower, return true (it is not a digit).
            cmpi.b  #'0',d0
            blo     \true

            ; Compare the character to the '9' character.
            ; If it is lower or equal, branch to \loop (it is a digit).
            ; If it is higher, return true (it is not a digit).
            cmpi.b  #'9',d0
            bls     \loop

\true       ; Return Z = 1 (error).
            ; (The BRA instruction does not modify Z.)
            ori.b   #%00000100,ccr
            bra     \quit

\false      ; Return Z = 0 (no error).
            andi.b  #%11111011,ccr

\quit       ; Restore registers from the stack and return from subroutine.
            ; (The MOVEM and RTS instructions do not modify Z.)
            movem.l (a7)+,d0/a0
            rts



StrLen      ; Save A0 on the stack.
            move.l  a0,-(a7)       

            ; Initialize the character counter to 0.
            ; (D0 = character counter).
            clr.l   d0

\loop       ; Test if a character is null.
            ; A0 is incremented by one
            ; (it now points to the next character).
            tst.b   (a0)+

            ; If the tested character is null, it is the end of string.
            ; We can exit.
            beq     \quit

            ; Otherwise, the counter is incremented by one.
            ; Then, branch to loop.
            addq.l  #1,d0
            bra     \loop

\quit       ; Stop the program.
            ; Restore AO from the stack.
            movea.l (a7)+,a0
            rts



IsMaxError  ; Save registers on the stack.
            movem.l d0/a0,-(a7)

            ; Get the length of the string (in D0).
            jsr     StrLen

            ; If the length is longer than 5 characters, return true (error).
            ; If the length is shorter than 5 characters, return false (no error).
            cmpi.l  #5,d0
            bhi     \true
            blo     \false

            ; If the length is equal to 5 characters:
            ; Successive comparisons with '3', '2', '7', '6' and '7'.
            ; If longer, return true (error).
            ; If shorter, return false (no error).
            ; If equal, compare to the next character.
            cmpi.b  #'3',(a0)+
            bhi     \true
            blo     \false

            cmpi.b  #'2',(a0)+
            bhi     \true
            blo     \false

            cmpi.b  #'7',(a0)+
            bhi     \true
            blo     \false

            cmpi.b  #'6',(a0)+
            bhi     \true
            blo     \false

            cmpi.b  #'7',(a0)
            bhi     \true

\false      ; Return Z = 0 (no error).
            ; (The BRA instruction does not modify Z.)
            andi.b  #%11111011,ccr
            bra     \quit

\true       ; Return Z = 1 (error).
            ori.b   #%00000100,ccr

\quit       ; Restore registers from the stack and return from subroutine.
            ; (The MOVEM and RTS instructions do not modify Z.)
            movem.l     (a7)+,d0/a0
            rts


Convert     ; If the string is empty,
            ; return false (error).
            tst.b   (a0)
            beq     \false

            ; (At this stage, the string is not empty.)
            ; If a character error occurs,
            ; return false (error).
            jsr     IsCharError
            beq     \false

            ; (At this stage, the string is not empty
            ; and contains only digits.)
            ; If the integer value of the string is higher than 32,767,
            ; return false (error).
            jsr     IsMaxError
            beq     \false

            ; The string is valid. We can convert it
            ; and return true (no error).
            jsr     Atoui

\true       ; Return Z = 1 (no error).
            ori.b   #%00000100,ccr
            rts

\false      ; Return Z = 0 (error).
            andi.b  #%11111011,ccr
            rts


Print       ; Save registers on the stack.
            movem.l d0/d1/a0,-(a7)

\loop       ; Load a character of the string into D0.
            ; If the character is null, it is the end of the string.
            ; We can exit the subroutine.
            move.b  (a0)+,d0
            beq     \quit

            ; Display the character.
            jsr     PrintChar

            ; Increment the column where the next character will be displayed
            ; and branch to \loop.
            addq.b  #1,d1
            bra     \loop

\quit       ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d0/d1/a0
            rts


NextOp1     ; If the character is null (end of string),
            ; the string does not contain any '+' or '-' operators.
            tst.b   (a0)
            beq     \quit

            ; Compare the character to '+' and '-'.
            cmpi.b  #'+',(a0)
            beq     \quit

            cmpi.b  #'-',(a0)
            beq     \quit

            ; Go on with the next character.
            addq.l  #1,a0
            bra     NextOp1

\quit       rts


NextOp2     ; If the character is null (end of string),
            ; the string does not contain any '*' or '/' operators.
            tst.b   (a0)
            beq     \quit

            ; Compare the character to '*' and '/'.
            cmpi.b  #'*',(a0)
            beq     \quit

            cmpi.b  #'/',(a0)
            beq     \quit

            ; Go on with the next character.
            addq.l  #1,a0
            bra     NextOp2

\quit       rts

GetNum      ; Save registers on the stack.
            movem.l d1/a1-a2,-(a7)

            ; Store the address of the string in A1.
            movea.l a0,a1

            ; Find the next operator or the null character
            ; (meaning the character that follows the number),
            ; and store its address in A2.
            jsr NextOp
            movea.l a0,a2

            ; Store the operator or the null character in D1.
            move.b (a2),d1

            ; Replace the operator by the null character.
            clr.b (a2)

            ; Convert the number
            ; (A0 must hold the memory location of the number).
            movea.l a1,a0
            jsr Convert

            ; If no error occurs,
            ; D0 holds the integer value of the number.
            ; We can return true (no error).
            beq \true

\false      ; Return false (error).
            ; D0 has not been modified.
            ; A0 points to the string.
            ; We just have to restore the operator held in D1.
            move.b d1,(a2)

            ; And return Z = 0.
            andi.b #%11111011,ccr
            bra \quit

\true       ; Return true (no error).
            ; First, restore the operator held in D1.
            move.b d1,(a2)

            ; Then, store the address that follows the number in A0.
            movea.l a2,a0

            ; Finally, return Z = 1.
            ori.b #%00000100,ccr

\quit       ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d1/a1-a2
            rts


GetExpr     ; Save registers on the stack.
            movem.l d1-d2/a0,-(a7)

            ; Convert the first number of the expression (result -> D0).
            ; If error, return false.
            jsr GetNum
            bne \false

            ; The first number is stored in D1.
            ; (D1 is used to contain the result of the successive operations.)
            move.l d0,d1

\loop       ; The operator or the null character is stored in D2.
            ; If it is the null character, return true (no error).
            move.b (a0)+,d2
            beq \true

            ; Convert the next number (result -> D0).
            ; If error, return false.
            jsr GetNum
            bne \false

            ; Determine the operation to perform (+, -, *, /).
            cmp.b #'+',d2
            beq \add

            cmp.b #'-',d2
            beq \subtract

            cmp.b #'*',d2
            beq \multiply

            bra \divide

 
\add        ; Perform the operation and branch to loop.
            add.l d0,d1
            bra \loop
            
\subtract   sub.l d0,d1
            bra \loop
            
\multiply   muls.w d0,d1
            bra \loop

\divide     ; If the divisor is null (division by 0), return false (error).
            tst.w d0
            beq \false

            ; The quotient is 16 bits wide.
            ; Perform a sign extend operation to increase the length to 32 bits.
            divs.w d0,d1
            ext.l d1
            bra \loop

\false      ; Return Z = 0 (error).
            andi.b #%11111011,ccr
            bra \quit

\true       ; Return Z = 1 (no error).
            ; Copy the final result into D0.
            move.l d1,d0
            ori.b #%00000100,ccr

\quit       ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d1-d2/a0
            rts


Uitoa       ; Save registers on the stack.
            movem.l d0/a0,-(a7)

            ; Push the null character (end of string) onto the stack.
            clr.w -(a7)

\loop       ; Limit D0 to 16 bits for the division.
            ; (Only the 16 LSBs hold the number to divide.)
            andi.l #$ffff,d0

            ; Divide D0 by 10 in order to get the remainder.
            ; The quotient is stored in the 16 LSBs.
            ; The remainder is stored in the 16 MSBs.
            divu.w #10,d0

            ; Move the remainder into the 16 LSBs.
            ; (The quotient moves to the 16 MSBs.)
            swap d0

            ; Convert the remainder into an ASCII character (8-bit operation).
            addi.b #'0',d0

            ; Push the character onto the stack (16-bit operation).
            move.w d0,-(a7)

            ; Move back the quotient into the 16 LSBs.
            swap d0

            ; If the quotient is not null,
            ; there are still some digits to be converted.
            ; So, branch to loop.
            tst.w d0
            bne \loop

            ; Otherwise, all the digits have been converted.
            ; They must be moved into the string.

\writeChar  ; Pop a character off the stack (16-bit operation).
            move.w (a7)+,d0

            ; And move it into the string (8-bit operation).
            move.b d0,(a0)+

            ; Continue as long as the character is not null.
            bne \writeChar

            ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d0/a0
            rts


Itoa        ; Save registers on the stack.
            movem.l d0/a0,-(a7)

            ; If D0.W is positive or null, branch to \positive.
            tst.w d0
            bpl \positive

\negative   ; Otherwise write the '-' character into the string.
            ; (And make A0.L point to the next character.)
            move.b #'-',(a0)+

            ; 0 – D0.W -> D0.W
            neg.w d0

\positive   ; Convert D0.W
            jsr Uitoa

\quit       ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d0/a0
            rts

            
GetInput    incbin "GetInput.bin"

PrintChar   incbin "PrintChar.bin"


            ; ==============================
            ; Data
            ; ==============================

sTest 		dc.b    "Hello World",0

sInput      dc.b    "Enter an expression:",0
sResult     dc.b    "Result:",0
sError      dc.b    "Error",0
sBuffer     ds.b    60

