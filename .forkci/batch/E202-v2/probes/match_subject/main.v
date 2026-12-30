import m

const limit = 'main'

fn main() {
	match limit {
		'main' { println('yes') }
		else { println('no') }
	}
	println(m.get())
}
