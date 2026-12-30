type Val = [2]int | int

fn make() &Val {
	mut l := [1, 2]!
	r := &Val(l)
	l[0] = 3
	return r
}

fn main() {
	v := make()
	println(*v)
}
