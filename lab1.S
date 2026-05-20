.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
  push {r4, r5, r6, lr} // Збереження робочих регістрів

  mov  r0, #19 // a
  mov  r1, #8 // b
  mov  r2, #3 // c

  sub  r3, r0, r1 // r3 = a - b
  cmp  r3, #0 // Перевірка умови (a - b) >= 0
  blt  negative_branch // Перехід до другої гілки

  add  r4, r0, r1 // r4 = a + b
  cmp  r2, #0 // Перевірка c на нуль
  beq  div_by_zero // Обробка ділення на нуль
  sdiv r0, r4, r2 // r0 = (a + b) / c
  b    done // Перехід до завершення

negative_branch:
  cmp  r2, #0 // Повторна перевірка c на нуль
  beq  div_by_zero // Обробка ділення на нуль
  sdiv r0, r3, r2 // r0 = (a - b) / c
  b    done // Перехід до завершення

div_by_zero:
  mov  r0, #0 // Нульовий результат при c = 0

done:
  pop  {r4, r5, r6, pc} // Повернення з функції
.size lab1, .-lab1
