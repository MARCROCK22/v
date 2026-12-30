struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

type Other = Host
type Another = Other

fn main() {
	o := Other{3}
	f := o.tagged[int]
	println(f(1))
	a := Another(o)
	g := a.tagged[string]
	println(g('x'))
}
