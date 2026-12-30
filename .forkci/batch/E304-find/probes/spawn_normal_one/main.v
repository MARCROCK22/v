fn main() {
	f := fn [U](y U) []U {
		return [y, y]
	}
	t := spawn f[string]('s')
	r := t.wait()
	println(r)
}
