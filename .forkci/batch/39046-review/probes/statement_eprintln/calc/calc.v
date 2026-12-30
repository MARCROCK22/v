module calc

const eprintln = note

fn note(n int) {
	println('noted ${n + 1}')
}

pub fn get() string {
	eprintln(1)
	return 'end'
}
