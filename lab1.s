#                                           ICS 51, Lab #1
#
#                                          IMPORTATNT NOTES:
#
#                       Write your assembly code only in the marked blocks.
#
#                       DO NOT change anything outside the marked blocks.
#
#
j main
###############################################################
#                           Data Section
.data
#


new_line: .asciiz "\n"
space: .asciiz " "
double_range_lbl: .asciiz "\nDouble range (Decimal Values) \nExpected output:\n1200 -690 104 \nObtained output:\n"
swap_bits_lbl: .asciiz "\nSwap bits (Hexadecimal Values)\nExpected output:\n75757575 FD5775DF 064B9A83 \nObtained output:\n"
count_bits_lbl: .asciiz "\nCount bits \nExpected output:\n20 24 13 \nObtained output:\n"
check_div_lbl: .asciiz "\nDivisibility check (Decimal Values) \nExpected output:\n100 17 808 \nObtained output:\n"

swap_bits_test_data:  .word 0xBABABABA, 0xFEABBAEF, 0x09876543
swap_bits_expected_data:  .word 0x75757575, 0xFD5775DF, 0x064B9A83

double_range_test_data: .word 945, -345, 0, -3, 55
double_range_expected_data: .word 1200, -690, 104

check_div_test_data: .word 98, 102, 101
check_div_expected_data: .word 100, 17, 808

hex_digits: .byte '0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F'

###############################################################
#                           Text Section
.text
# Utility function to print hexadecimal numbers
print_hex:
move $t0, $a0
li $t1, 8 # digits
lui $t2, 0xf000 # mask
mask_and_print:
# print last hex digit
and $t4, $t0, $t2
srl $t4, $t4, 28
la    $t3, hex_digits
add   $t3, $t3, $t4
lb    $a0, 0($t3)
li    $v0, 11
syscall
# shift 4 times
sll $t0, $t0, 4
addi $t1, $t1, -1
bgtz $t1, mask_and_print
exit:
jr $ra
###############################################################
###############################################################
###############################################################
#                            PART 1 (Count Bits)
#
# You are given an 32-bits integer stored in $t0. Count the number of 1's
#in the given number. For example: 1111 0000 should return 4
count_bits:
move $t0, $a0
############################## Part 1: your code begins here ###
li $t1, 0
li $t2, 32

final_count:
andi $t3, $t0, 1
add $t1, $t1, $t3
srl $t0, $t0, 1
addi $t2, $t2, -1
bgtz $t2, final_count 

move $t0, $t1

############################## Part 1: your code ends here ###
move $v0, $t0
jr $ra

###############################################################
###############################################################
###############################################################
###############################################################
###############################################################
###############################################################
#                            PART 2 (Swap Bits)
#
# You are given an 32-bits integer stored in $t0. You need swap the bits
# at odd and even positions. i.e. b31 <-> b30, b29 <-> b28, ... , b1 <-> b0
# The result must be stored inside $t0 as well.
swap_bits:
move $t0, $a0
############################## Part 2: your code begins here ###
move $t0, $a0
li $t3, 0xAAAAAAAA
li $t4, 0x55555555
and $t3, $t0, $t3
and $t4, $t0, $t4
srl $t3, $t3, 1
sll $t4, $t4, 1 
or $t0, $t3, $t4         
############################## Part 2: your code ends here ###
move $v0, $t0
jr $ra

###############################################################
###############################################################
###############################################################
#                           PART 3
#
# You are given three integers. You need to find the smallest
# one and the largest one and multiply their sum by two and return it.
#
# Implementation details:
# The three integers are stored in registers $t0, $t1, and $t2. You
# need to store the answer into register $t0. It will be returned by the
# function to the caller.

double_range:
move $t0, $a0 # A
move $t1, $a1 # B
move $t2, $a2 # C
############################### Part 3: your code begins here ##


move $t3, $t0  # Use t3 for smallest value

move $t4, $t0  # Use t4 for largest value


blt $t1, $t3, UpdateT3FromT1
bgt $t1, $t4, UpdateT4FromT1
j CheckT2FromT1

UpdateT3FromT1:
move $t3, $t1
j CheckT2FromT1

UpdateT4FromT1:
move $t4, $t1

CheckT2FromT1:

blt $t2, $t3, UpdateT3FromT2
bgt $t2, $t4, UpdateT4FromT2
j Compute

UpdateT3FromT2:
move $t3, $t2
j Compute

UpdateT4FromT2:
move $t4, $t2

Compute:

add $t0, $t3, $t4

sll $t0, $t0, 1
move $v0, $t0
jr $ra
############################### Part 3: your code ends here  ##
move $v0, $t0
jr $ra

###############################################################
###############################################################
###############################################################
#                           PART 4
#
# You are given a input integer value. Based on the pseudocode given below, you need to
# perform the correct operation on the intiger based on what value it is divisible by.
#
# Implementation details:
# The three integers are stored in registers $t0. You will need to store the answer
#	into register $t0. It will be returned by the function to the caller.

check_div:
move $t0, $a0 # input
############################### Part 4: your code begins here ##

rem $t1, $t0, 2
beq $t1, $zero, even
j odd

even:
rem $t1, $t0, 3
beq $t1, $zero, div_by_6

rem $t1, $t0, 7
beq $t1, $zero, add_two

add $t0, $t0, $t0
j end

div_by_6:
li $t2, 6
div $t0, $t2
mflo $t0
j end

add_two:
addi $t0, $t0, 2
j end

odd:
rem $t1, $t0, 5
beq $t1, $zero, add_seven

rem $t1, $t0, 3
beq $t1, $zero, div_by_3

sll $t0, $t0, 3
j end

add_seven:
addi $t0, $t0, 7
j end

div_by_3:
li $t2, 3
div $t0, $t2
mflo $t0
j end

end:
move $v0, $t0
jr $ra
############################### Part 4: your code ends here  ##
move $v0, $t0
jr $ra

###############################################################
###############################################################
###############################################################
#                          Main Function
main:

li $v0, 4
la $a0, new_line
syscall
la $a0, count_bits_lbl
syscall

# Testing part 2
li $s0, 3 # num of test cases
li $s1, 0
la $s2, swap_bits_test_data

test_p1:
add $s4, $s2, $s1
# Pass input parameter
lw $a0, 0($s4)
jal count_bits

move $a0, $v0        # $integer to print
li $v0, 1
syscall

li $v0, 4
la $a0, space
syscall

addi $s1, $s1, 4
addi $s0, $s0, -1
bgtz $s0, test_p1

li $v0, 4
la $a0, new_line
syscall
la $a0, swap_bits_lbl
syscall

# Testing part 2
li $s0, 3 # num of test cases
li $s1, 0
la $s2, swap_bits_test_data

test_p2:
add $s4, $s2, $s1
# Pass input parameter
lw $a0, 0($s4)
jal swap_bits

move $a0, $v0
jal print_hex
li $v0, 4
la $a0, space
syscall

addi $s1, $s1, 4
addi $s0, $s0, -1
bgtz $s0, test_p2

li $v0, 4
la $a0, new_line
syscall
la $a0, double_range_lbl
syscall


# Testing part 3
li $s0, 3 # num of test cases
li $s1, 0
la $s2, double_range_test_data

test_p3:
add $s4, $s2, $s1
# Pass input parameter
lw $a0, 0($s4)
lw $a1, 4($s4)
lw $a2, 8($s4)
jal double_range

move $a0, $v0        # $integer to print
li $v0, 1
syscall

li $v0, 4
la $a0, space
syscall

addi $s1, $s1, 4
addi $s0, $s0, -1
bgtz $s0, test_p3

li $v0, 4
la $a0, new_line
syscall
la $a0, check_div_lbl
syscall

# Testing part 4
li $s0, 3 # num of test cases
li $s1, 0
la $s2, check_div_test_data

test_p4:
add $s4, $s2, $s1
# Pass input parameter
lw $a0, 0($s4)
jal check_div

move $a0, $v0        # $integer to print
li $v0, 1
syscall

li $v0, 4
la $a0, space
syscall

addi $s1, $s1, 4
addi $s0, $s0, -1
bgtz $s0, test_p4

_end:
# end program
li $v0, 10
syscall

