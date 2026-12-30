import m

fn time() int {
	return 1
}

fn index() int {
	return 2
}

struct Box {
	a int = time()
	b int = index()
}

fn main() {
	b := m.make[Box]()
	println('${b.a} ${b.b}')
}
