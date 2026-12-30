#include <time.h>

struct C.tm {
	tm_year int
}

fn main() {
	t := $zero(C.tm)
	println(t.tm_year)
}
