module calc

const stop = note

fn note(s string) {
	println('note ' + s)
}

pub fn get() string {
	stop('a')
	return 'end'
}
