import m

struct Mine {
	box m.Box
	o m.Outer2
}

fn main() {
	println(m.Outer{}.box.s())
	println(m.Outer{n: 1}.box.s())
	println(m.Outer2{}.outer.box.s())
	println(m.Outer2{}.box.s())
	println(Mine{}.box.s())
	println(Mine{}.o.outer.box.s())
}
