#include <stdio.h>

int main() {
	int hedef=100;
	int *ptr = &hedef;
	
	printf("1.Baslangıc degeri: %d\n", hedef);
	printf("2. 'hedef' degsıkenın ram adresi: %p\n", (void*)&hedef);
	printf("3. 'ptr' icinde tutulan adres: %p\n", (void*)ptr);

	*ptr=999;

	printf("4.pointer ile degıstırkten sonra deger: %d\n", hedef);
	return 0;
}
