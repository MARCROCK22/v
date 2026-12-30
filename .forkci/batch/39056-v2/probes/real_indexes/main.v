struct Table[T] {
	names []T
	by    map[string]T
	fns   []fn (T) T
}

fn (t Table[T]) name[U](_ U) string {
	return U.name
}

struct Other {
	x int
}

fn (o Other) names[U](_ U) string {
	return U.name
}

fn (o Other) by[U](_ U) string {
	return U.name
}

fn (o Other) fns[U](_ U) string {
	return U.name
}

fn same[T](x T) T {
	return x
}

fn run[A](a A) {
	t := Table[A]{
		names: [a, a]
		by:    {
			'k': a
		}
		fns:   [same[A]]
	}
	i := 1
	key := 'k'
	x := t.names[i]
	y := t.by[key]
	f := t.fns[i - 1]
	z := f(a)
	println(x)
	println(y)
	println(z)
	println(t.names[0..i].len)
	o := Other{}
	g := o.names[A]
	println(g(a))
}

fn main() {
	run(1.5)
	run('s')
}
