fn word(ok bool) ?string {
	if ok {
		return 'word'
	}
	return none
}

const x = (word(false) or { 'none' }).to_upper()

fn main() {
	println(x)
}
