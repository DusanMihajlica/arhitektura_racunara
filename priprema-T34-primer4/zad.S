# autor: Imenko Prezimić INDEX ra1234-2023
# unsigned long long postavi_jedinice(unsigned long long *vrednost)
.section .text
.globl postavi_jedinice
postavi_jedinice:
	pushl %ebp
	movl %esp, %ebp
	subl $4, %esp
	pushl %ebx
	
	movl 8(%ebp), %eax
	movl $0, %edx
	movl $1, %ecx
petlja1:
	cmpl $0, %ecx
	je kraj1
	testl (%eax), %ecx
	jnz preskoci1
	incl %edx
preskoci1:
	shll %ecx
	jmp petlja1

kraj1:
	movl $1, %ecx
petlja2:
	cmpl $0, %ecx
	je kraj2
	testl 4(%eax), %ecx
	jnz preskoci2
	incl %edx
preskoci2:
	shll %ecx
	jmp petlja2
kraj2:
	movl $0, %eax
	movl $0, %ecx
	movl $1, -4(%ebp)
	movl $0, %ebx
petlja3:
	cmpl %edx, %ebx
	je kraj3
	orl -4(%ebp), %ecx
	shll -4(%ebp)
	incl %ebx
	jmp petlja3
	
kraj3:
	movl $1, -4(%ebp)
	movl $0, %ebx
petlja4:
	cmpl %edx, %ebx
	je kraj_pp
	orl -4(%ebp), %eax
	shll -4(%ebp)
	incl %ebx
	jmp petlja4

kraj_pp:
	movl %ecx, %edx
	popl %ebx
	movl %ebp, %esp
	popl %ebp
	ret


