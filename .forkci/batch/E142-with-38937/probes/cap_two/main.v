struct Box {
	v fn (int, string) string = fn (n int, text string) string {
		f := fn [n, text] () string {
			return '${text}${n}'
		}
		return f()
	}
}

fn main() {
	b := Box{}
	println(b.v(4, 'a'))
}
