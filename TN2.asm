
.data
aqi:  .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
      .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
m1:   .asciiz "Cao nhat: "
m2:   .asciiz " luc "
m3:   .asciiz " gio\n"
mng:   .asciiz "Ngay "
mgach:  .asciz " - "
.text
.globl main
main:
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max
  la   $a0, aqi
  li   $a1, 8
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max
  la   $a0, aqi
  addi $a0, $a0, 48
  li   $a1, 12
  jal  max_hour
  add  $a0, $v0, $zero
  addi $a1, $v1, 12       # doi chi so trong doan thanh gio trong ngay
  jal  print_max
  li   $v0, 10
  syscall

max_hour:
  lw   $v0, 0($a0)
  li   $v1, 0
  li   $t0, 1
loop:
  slt  $t1, $t0, $a1
  beq  $t1, $zero, done
  sll  $t1, $t0, 2
  add  $t1, $a0, $t1
  lw   $t2, 0($t1)
  slt  $t3, $v0, $t2
  beq  $t3, $zero, next
  add  $v0, $t2, $zero
  add  $v1, $t0, $zero
next:
  addi $t0, $t0, 1
  j    loop
done:
  jr   $ra
  
print_max:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  jr   $ra

