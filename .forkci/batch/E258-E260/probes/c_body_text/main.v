fn word(ok bool) ?string {
	if ok {
		return 'word'
	}
	return none
}

const x = word(false) or { 'a' + 'b'.repeat(2) }

fn main() {
	println(x)
}
