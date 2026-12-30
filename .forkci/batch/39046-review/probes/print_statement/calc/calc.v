module calc

const eprintln = note

fn note(s string) {
	println('note ' + s)
}

pub fn get() string {
	eprintln('a')
	return 'end'
}
