module calc

const trace = note

fn note(n int) {
	println('note ${n}')
}

pub fn get() string {
	trace(1)
	return 'end'
}
