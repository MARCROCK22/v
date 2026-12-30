struct Vec {
	x int
}

fn f(list []Vec) int {
	o := ?&Vec(&list[0])
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([Vec{
					x: 1
				}]))
}
