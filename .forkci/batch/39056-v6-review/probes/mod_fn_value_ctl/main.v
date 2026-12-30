import shapes

fn run[A](a A) {
	f := shapes.names[A]
	println(f(a))
	b := shapes.Box[A]{a}
	println(b.names[A](a))
}

fn main() {
	run(u8(1))
}
