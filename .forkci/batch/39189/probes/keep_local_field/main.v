import user

struct Own {
	inc fn (int) int = add_two
}

fn add_two(n int) int {
	return n + 2
}

fn main() {
	calc := Own{}
	t := spawn calc.inc(5)
	println(t.wait())
	println(user.run())
}
