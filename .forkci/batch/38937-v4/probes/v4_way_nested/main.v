import m

struct Mine {
	o m.Outer
}

fn main() {
	size := 'mine'
	println(m.Outer{}.box.s())
	println(Mine{}.o.box.s())
	println(size)
}
