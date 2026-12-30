struct Vec {
	x int
}

fn f[T](list []T) int {
	o := []?T{len: 2}
	return o.len
}

fn main() {
	println(f([Vec{
					x: 1
				}]))
}
