struct Row {}

fn Row.kind[A]() string {
	return A.name
}

fn Row.plain() string {
	return 'p'
}

fn main() {
	println(Row.kind[int]())
}
