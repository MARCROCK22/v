struct Row {}

fn Row.kind[A]() string {
	return A.name
}

fn Row.plain() string {
	return 'p'
}

fn main() {
	f := Row.kind[int]
	println(f())
}
