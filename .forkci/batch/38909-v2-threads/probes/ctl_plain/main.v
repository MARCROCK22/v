fn run(x string) {
	f := fn (x string) []string {
		return [x, x]
	}
	t := spawn f(x)
	println(t.wait())
}

fn main() {
	run('s')
}
