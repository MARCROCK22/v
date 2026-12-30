struct Own {
	name int = 5
}

fn f() (int, int) {
	return Own{}.name + 1, Own{}.name
}

fn main() {
	a, b := f()
	println(a + b)
}
