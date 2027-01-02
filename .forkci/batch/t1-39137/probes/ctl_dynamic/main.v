const saved = list()

fn list() []int {
	return [1, 2]
}

fn main() {
	println(saved)
	println('${saved}')
	println(saved[1])
	for x in saved {
		println(x)
	}
	println(saved.len)
	println(saved[1..])
	println(saved.map(it * 2))
}
