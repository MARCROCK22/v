fn main() {
	a := 1
	b := 2
	values := [&a, &b]
	println(values.len)
	println(*values[1])
}
