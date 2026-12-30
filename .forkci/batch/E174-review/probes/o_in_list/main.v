fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		println(x in [5, 6])
		mut list := []int{}
		list << x
		println(list)
	}
}

fn main() {
	run()
}
