const list = [1, 2]!

fn at(n int) int {
	return n
}

fn main() {
	x := list[at(9)] or { 7 }
	println(x)
}
