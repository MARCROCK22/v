fn find(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const maybe = find(5)

fn run[T](other T) string {
	if maybe == none {
		return 'none'
	} else if maybe != none {
		return 'yes ${other}'
	}
	return 'else'
}

fn main() {
	println(run(1))
	println(run('a'))
}
