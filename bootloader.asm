data segment
    
    BOOTLOADER_INITIALIZATION_MSG db "Bootloader Simulation Started...$" ; String that shows at the beginning of the program. If you can see it, the program has started successfully.

data ends   
    
code segment
start:

    MOV ax, data ; Insert in ax the segment of the address where the data segment starts
    MOV ds, ax ; Move the segment from ax to ds (Data Segment)                

    LEA SI, BOOTLOADER_INITIALIZATION_MSG 
    
    CALL PRINTING_CHARACTERS       

    PRINTING_CHARACTERS PROC ;PROCEDURE START
    
        MOV ah, 0x0e ;0x0e is the function code used to activate the "teletype output" mode in case the Interrupt 10h is called.
        JMP ProcedureControls
        
        ProcedureControls:
            MOV al, [si] ; Moving the value of the character whom SI is pointing to, in the AL register
            CMP al, 0x24 ; 0x24 is the ASCII code for "$", whom is at the end of every string, used to exit the function  
            JE ExitProcedure ; If AL == $ it means we have come to the end of our sting, and we can exit the program
            JNE PrintCharacter ; IF AL != $ it means the string isn't finished yet so we continue printing characters 
        
        PrintCharacter:
            INT 10h ; Calls the interrupt 10h whom performs the teletype output, printing the character in the AL register
            INC si ; Increments SI, meaning, SI is pointing to the next character in the string
            JMP ProcedureControls ; After printing the character on screen, it jumps to the control label, where it control if the string is finished or not.
        
        ExitProcedure:
            RET ;Exit the procedure        

    PRINTING_CHARACTERS ENDP ;PROCEDURE END
    
    READING_KERNEL_FROM_HDD PROC ;PROCEDURE START
        ;This procedure will use the 13h interrupt with the 0x02 mode (Read Sectors From Drive) using the CHS (Cylinder Sector Head) method of retrieving data - TO CONTINUE
        
            
    READING_KERNEL_FROM_HDD ENDP ;PROCEDURE END
        
    mov ax, 4c00h ; exit to operating system.
 
    INT 21h
         
code ends

END start