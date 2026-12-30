struct Row {}

fn Row.kind[A]() string {
	return A.name
}

fn Row.plain() string {
	return 'p'
}

fn call(f fn () string) string {
	return f()
}

fn main() {
	println(call(Row.kind[int]))
}
