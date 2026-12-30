fn main() {
	a := 1
	b := 2
	p := &a
	q := &b
	values := [*p, *q]
	println(values)
}
