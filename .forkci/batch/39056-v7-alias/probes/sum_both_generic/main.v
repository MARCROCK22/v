type Value = int | string
type Named = Value

fn (r Value) tagged[T](x T) string {
	return 'value ${x} ${T.name}'
}

fn (r Named) tagged[T](x T) string {
	return 'named ${x} ${T.name}'
}

fn run[A](a A) {
	u := Named(Value('a'))
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
