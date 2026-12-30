fn main() {
	mut o := ?[]int([1, 2])
	p := &o
	if v := *p {
		println(v)
	}
}
