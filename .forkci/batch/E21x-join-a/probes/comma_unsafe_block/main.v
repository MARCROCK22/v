fn main() {
	a := 1
	p := &a
	values := [unsafe { *p }, 3]
	println(values)
}
