fn load() []int {
	println('load')
	return [1, 2]
}

const list = load()
const x = list[0]
const y = list[1] + 1

fn main() {
	println(x)
	println(y)
}
