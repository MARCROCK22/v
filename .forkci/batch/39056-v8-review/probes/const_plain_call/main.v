import shapes

const holder = shapes.Box{9}

fn run[A](a A) {
	println(a)
	r := holder.names[A](a)
	println(r)
}

fn main() {
	run(u8(1))
	run('s')
}
