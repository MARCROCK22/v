import m

fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	println(m.make[Box]().n)
	println(m.own())
}
