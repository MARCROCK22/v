import m

struct Mine {
	box m.Box
}

const one = m.Box{}
const two = [m.Box{}]
const three = Mine{}

fn main() {
	println(one.s())
	println(two[0].s())
	println(three.box.s())
}
