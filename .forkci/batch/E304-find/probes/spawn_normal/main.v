fn main() {
	f := fn [U](y U) []U {
		return [y, y]
	}
	t := spawn f[string]('s')
	r := t.wait()
	println(r)
	t2 := spawn f[int](1)
	r2 := t2.wait()
	println(r2)
}
