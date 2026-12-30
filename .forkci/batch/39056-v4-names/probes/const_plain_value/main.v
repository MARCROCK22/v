import shapes

const holder = shapes.Box{9}

fn run[A](a A) {
	println(a)
	f := holder.names[A]
	r := f(a)
	println(r)
}

fn main() {
	run(u8(1))
	run('s')
}
