struct Vec {
	x int
}

fn f(list []Vec) int {
	o := ?[]Vec(list)
	if o != none {
		return o.len
	}
	return 0
}

fn main() {
	println(f([Vec{
					x: 1
				}]))
}
