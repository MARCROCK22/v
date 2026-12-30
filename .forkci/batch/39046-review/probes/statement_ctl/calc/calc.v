module calc

const act = note

fn note(n int) {
	println('noted ${n + 1}')
}

pub fn get() string {
	act(1)
	return 'end'
}
