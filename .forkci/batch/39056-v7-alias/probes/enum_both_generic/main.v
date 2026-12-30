enum Color {
	red
	green
}

type Paint = Color

fn (r Color) tagged[T](x T) string {
	return 'color ${x} ${T.name}'
}

fn (r Paint) tagged[T](x T) string {
	return 'paint ${x} ${T.name}'
}

fn run[A](a A) {
	u := Paint(Color.green)
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
