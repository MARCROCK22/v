fn get(n int) ?int {
	return n
}

const x = get(5)

fn show(x ?string) {
	if x != none {
		println(x.len)
	}
}

fn main() {
	show('abc')
	println(x or { 0 })
}
