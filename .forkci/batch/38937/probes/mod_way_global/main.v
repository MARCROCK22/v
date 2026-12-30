import m

struct Mine {
	box m.Box
}

__global one = m.Box{}
__global two m.Box
__global three = &m.Box{}
__global four = Mine{}

fn main() {
	println(one.s())
	println(two.s())
	println(three.s())
	println(four.box.s())
}
