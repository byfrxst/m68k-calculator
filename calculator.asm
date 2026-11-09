            ; ==============================
            ; Vector Initialization
            ; ==============================

            org     $4

vector_001  dc.l    Main

            ; ==============================
            ; Main Program
            ; ==============================

            org     $500

Main        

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


NextOp      ; If the character is null (end of string),
            ; the string does not contain any operators.
            ; A0 points to the null character. Branch to \quit.
            tst.b   (a0)
            beq     \quit

            ; Compare successively the character to the 4 operators.
            ; If the character is an operator, branch to \quit.
            ; (A0 holds the address of the operator.)
            cmpi.b  #'+',(a0)
            beq     \quit

            cmpi.b  #'-',(a0)
            beq     \quit

            cmpi.b  #'*',(a0)
            beq     \quit

            cmpi.b  #'/',(a0)
            beq     \quit

            ; Go on with the next character.
            addq.l  #1,a0
            bra     NextOp

\quit       ; Return from subroutine.
            rts

GetNum      ; Save registers on the stack.
            movem.l d1/a1/a2,-(a7)

            ; Save the original D0 and A0 on the stack in case of an error.
            ; If  returns False, A0.L and D0.L must not change.
            movem.l d0/a0,-(a7)
            
            ; Use A1 and A2 to flank a number.
            ; A1 points to the start of the number.
            movea.l a0,a1

            ; use the NextOp subroutine to find the next operator of null character.
            jsr     NextOp

            ; A2 points to the operator or null character flanking at the end of the number.
            movea.l a0,a2

            ; Use D1 to store the character that follows the number.
            move.b  (a2),d1

            ; Isolate the number from the string by replacing the character that follows it by the null character.
            clr.b   a2

            ; Use the Convert subroutine to convert the isolatred number.
            ; Converts expects the string pointer in A0, so move A1 into A0.
            movea.l a1,a0
            jsr     Convert

            ; Convert returns Z = 1 on sucess and Z = 0 on error.
            beq     \sucess

\error      ; Replaced the character saved in D1 in his original memory location.
            move.b  d1,(a2)
            ; Restored the original D0 and A0 since a convertion error occured.
            movem.l (a7)+,d0/a0

            ; Return Z = 0 (error).
            andi.b  #%11111011,ccr
            bra     \quit

\sucess     ; Replaced the character saved in D1 in his original memory location.
            move.b  d1,(a2)

            ; Conversion was right 
            ; Discards the saved original D0 and A0 from the stack.
            addq.l #8,a7

            ; A0.L returns the address of the character that follows the converted number.
            movea.l a2,a0
            
            ; Return Z = 1 (no error).
            ori.b   #%00000100,ccr

\quit       ; Restore registers from the stack and return from subroutine.
            movem.l (a7)+,d1/a1/a2
            rts


            ; ==============================
            ; Data
            ; ==============================

sTest 		dc.b    "Hello World",0
