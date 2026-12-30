type Names = map[string]int

fn (r Names) tagged[T](x T) string {
	return 'names ${x} ${T.name}'
}

fn run[A](a A) {
	u := Names({
		'a': 1
	})
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
