fn main() {
	a := 7
	p := &a
	mut calls := 0
	value := unsafe {
		calls = 3
		*p
	}
	println(calls)
	println(value)
}
