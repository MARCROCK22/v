struct S {
	n int
}

fn main() {
	a := 7
	b := 2
	println(S{ n: a - -b }.n)
	println(a * b)
}
