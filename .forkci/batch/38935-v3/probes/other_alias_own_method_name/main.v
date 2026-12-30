type More = []int

fn (m More) backwards() []string {
	return ['own']
}

fn main() {
	m := More([1])
	println(m.backwards())
}
