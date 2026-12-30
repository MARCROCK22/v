fn main() {
	mut x := 1
	mut list := [5]
	p := &x
	q := list[0]
	unsafe {
		r := q + 1
		*p = r
	}
	println(x)
	println(q)
}
