fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn kind[T](a T) string {
	return '${T.name} ${a}'
}

fn run() {
	if x != none {
		println(kind(x))
	}
}

fn main() {
	run()
}
