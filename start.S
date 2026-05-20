.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function

vtable:
  .word __stack_start // Початкове значення SP
  .word __hard_reset__+1 // Адреса Reset-обробника
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // Завантаження верхівки стека
  mov sp, r0 // Встановлення SP

  bl lab1 // Виклик основної функції

hang:
  b hang // Нескінченне очікування
.size __hard_reset__, .-__hard_reset__
