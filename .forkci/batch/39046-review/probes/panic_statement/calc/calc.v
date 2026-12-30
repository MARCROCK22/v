module calc

const panic = note

fn note(s string) {
	println('note ' + s)
}

pub fn get() string {
	panic('a')
	return 'end'
}
