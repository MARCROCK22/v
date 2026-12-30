fn main() {
	for i in 0 .. 3 {
		list := ['a'.repeat(4), 'b'.repeat(4)]
		text := list[i] or { 'none'.repeat(2) }
		println(text)
	}
}
