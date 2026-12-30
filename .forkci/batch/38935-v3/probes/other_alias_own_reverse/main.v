type More = []int

fn (m More) reverse() []string {
	return ['own']
}

fn main() {
	m := More([1])
	println(m.reverse())
}
