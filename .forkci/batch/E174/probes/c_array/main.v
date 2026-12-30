fn list() ?[]int {
	return [1, 2]
}

const x = list()

fn run() {
	if x != none {
		println(x[1])
		println(x.len)
		for v in x {
			println(v)
		}
	}
}

fn main() {
	run()
}
