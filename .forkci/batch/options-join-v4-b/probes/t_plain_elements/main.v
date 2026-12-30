struct Vec {
	x int
}

fn f(list []Vec) int {
	o := []?Vec{len: 2}
	return o.len
}

fn main() {
	println(f([Vec{
					x: 1
				}]))
}
