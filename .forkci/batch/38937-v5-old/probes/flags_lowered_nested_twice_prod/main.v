import m

struct Mine {
	o m.Outer
}

fn main() {
	println(Mine{}.o.box.c)
}
