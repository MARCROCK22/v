type Value = int | string
type Named = Value

fn (r Value) tagged[T](x T) string {
	return 'value ${x} ${T.name}'
}

fn (r Named) tagged[T](x T) string {
	return 'named ${x} ${T.name}'
}

fn main() {
	u := Named(Value('a'))
	f := u.tagged[int]
	println(f(5))
}
