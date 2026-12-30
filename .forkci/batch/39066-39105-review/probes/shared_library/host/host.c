#include <dlfcn.h>
#include <stdio.h>
int main(void) {
	void *l = dlopen("./lib.so", RTLD_NOW);
	if (!l) { puts(dlerror()); return 1; }
	int (*f)(int) = (int (*)(int))dlsym(l, "roundtrip");
	int (*b)(void) = (int (*)(void))dlsym(l, "back_value");
	printf("%d %d\n", f(7), b());
	return 0;
}
