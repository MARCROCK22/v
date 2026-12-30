module main

import value { Box }

struct S[T] {
	w T
	n int = Box[int]{ v: 4 }.v
}
