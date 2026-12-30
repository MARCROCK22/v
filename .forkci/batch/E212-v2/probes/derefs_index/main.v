fn main() {
	a := 1
	b := 2
	list := [&a, &b]
	values := [*list[0] *list[1]]
	println(values)
}
