const list = [1, 2]!

fn at(n int) int {
	return n
}

const x = list[at(9)] or { 7 }

fn main() {
	println(x)
}
