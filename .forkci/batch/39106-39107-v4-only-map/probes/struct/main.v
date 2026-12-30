fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

struct Box {
	n int
}

const table = load()
const x = Box{
	n: table['k']
}

fn main() {
	println(x.n)
}
