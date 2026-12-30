fn word(ok bool) ?string {
	if ok {
		return 'word'
	}
	return none
}

const x = word(true)?.len

fn main() {
	println(x)
}
