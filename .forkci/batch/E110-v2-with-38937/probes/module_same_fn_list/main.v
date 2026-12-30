import m

fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	println(m.make[Box](1)[0].n)
	println(m.make[Box](2)[1].n)
}
