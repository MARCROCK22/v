const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	println('a ${saved} b ${saved[1]}')
}
