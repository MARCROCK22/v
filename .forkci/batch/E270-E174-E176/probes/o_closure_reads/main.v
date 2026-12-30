fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		x := 9
		f := fn [x] () int {
			return x + 1
		}
		println(f())
	}
}

fn main() {
	run()
}
