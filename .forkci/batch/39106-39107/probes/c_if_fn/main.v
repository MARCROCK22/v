fn yes() bool {
	return true
}

fn inc(n int) int {
	return n + 1
}

fn dec(n int) int {
	return n - 1
}



const x = if yes() { inc } else { dec }

fn main() {
	println(x(5))
}
