fn label() string {
	text := 'abc'
	cb := fn [text] () string {
		return text
	}
	return cb()
}

fn main() {
	a := label()
	b := 'x'.repeat(3)
	println(a)
	println(b)
}
