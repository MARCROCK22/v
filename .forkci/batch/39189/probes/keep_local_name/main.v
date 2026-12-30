import user

struct Own {}

fn (o Own) inc(n int) int {
	return n + 2
}

fn run(calc Own) int {
	t := spawn calc.inc(1)
	return t.wait()
}

fn main() {
	calc := Own{}
	t := spawn calc.inc(5)
	println(t.wait())
	println(run(calc))
	println(user.run())
}
