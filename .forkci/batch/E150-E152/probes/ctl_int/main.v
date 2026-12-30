fn set(mut n int, other int) {
	n = other
}

fn main() {
	mut n := 5
	set(mut n, 6)
	println(n)
}
