fn word(ok bool) ?string {
	if ok {
		return 'word'
	}
	return none
}

fn main() {
	x := word(false) or { 'a' + 'b'.repeat(2) }
	println(x)
}
