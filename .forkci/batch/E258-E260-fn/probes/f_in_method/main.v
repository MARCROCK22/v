fn word(ok bool) ?string {
	if ok {
		return 'word'
	}
	return none
}

fn main() {
	x := (word(false) or { 'none' }).to_upper()
	println(x)
}
