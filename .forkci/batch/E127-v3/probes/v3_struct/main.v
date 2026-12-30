struct S {
	list []int
}

fn main() {
	a := [1, 2]
	b := [10, 20]
	c := [100, 200]
	values := [
		S{ list: [1] }.list[0]
			+ a[1]
			+ 1
		-1
	]
	println(values)
}
