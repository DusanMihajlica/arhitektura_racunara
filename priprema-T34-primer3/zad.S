# autor: Imenko Prezimić INDEX ra1234-2023
# void oduzmi_niz(long long *a, long *b, long long *r, int n)
.section .text
.globl oduzmi_niz
oduzmi_niz:
	pushl %ebp
	movl %esp, %ebp
	subl $4, %esp
	pushl %ebx
	pushl %esi
	
	movl 8(%ebp), %eax
	movl 12(%ebp), %ebx
	movl 16(%ebp), %ecx
	movl 20(%ebp), %edx
	
	subl $1, %edx

petlja:
	movl 4(%eax, %edx, 8), %esi
	cmpl 4(%ebx, %edx, 8), %esi
	jg veci
	jl manji
	movl (%eax, %edx, 8), %esi
	cmpl (%ebx, %edx, 8), %esi
	jge veci
manji:
	movl (%ebx, %edx, 8), %esi
	subl (%eax, %edx, 8), %esi
	movl %esi, (%ecx, %edx, 8)
	movl 4(%ebx, %edx, 8), %esi
	sbbl 4(%eax, %edx, 8), %esi
	movl %esi, 4(%ecx, %edx, 8)
	jmp preskoci
	
veci:
	movl (%eax, %edx, 8), %esi
	subl (%ebx, %edx, 8), %esi
	movl %esi, (%ecx, %edx, 8)
	movl 4(%eax, %edx, 8), %esi
	sbbl 4(%ebx, %edx, 8), %esi
	movl %esi, 4(%ecx, %edx, 8)
preskoci:
	decl %edx
	jns petlja

kraj_pp:
	popl %esi
	popl %ebx
	movl %ebp, %esp
	popl %ebp
	ret
	
