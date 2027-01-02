fn make_words() [3]string {
	return ['alpha', 'beta', 'gamma']!
}

const words = make_words()

fn use_copy() string {
	copied := words
	return '${copied}'
}

fn main() {
	println('${words}')
	println(use_copy())
	println(words.str())
	cl := words.clone()
	println('${cl}')
	mapped := words.map(it + '!')
	println('${mapped}')
	filtered := words.filter(it.len > 4)
	println('${filtered}')
	println('${words}')
}
