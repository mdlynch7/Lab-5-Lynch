.section .data
numbers: .long 12, 45, 67, 2, 89, 23, 5, 90, 11, 34
count: .long 10

.section .text
.globl _start 
_start:
    movl $0, %ebx       # stores current max (inializes to 0)
    movl $0, %ecx       # loop index, counter
    lea numbers, %rsi

loop_check:
    cmpl $10, %ecx      # while counter is less than 10
    jge end_loop

    # actual loop for determining max value
    movl (%rsi, %rcx, 4), %eax      # loads current number of numbers array into eax
    cmpl %ebx, %eax     # compares number[index]with current max
    jle next_element    # if numbers[index] <= max, skip
    movl %eax, %ebx     # else, max is the current number

next_element:
    incl %ecx           # increases counter
    jmp loop_check      # repeats the loop

end_loop:
    # ending of program with the max of the array
    movl $60, %eax
    movl %ebx, %edi
    syscall