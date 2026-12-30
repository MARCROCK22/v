type Ids = []int

fn (r Ids) tagged[T](x T) string {
	return 'ids ${x} ${T.name}'
}

fn run[A](a A) {
	u := Ids([3])
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
