interface Named {
	name string
}

struct User {
	name string
}

fn (v Named) tag[T](x T) string {
	return '${v.name}:${x}'
}

struct Outer {
	v Named
}

fn main() {
	o := Outer{
		v: Named(User{'u'})
	}
	f := o.v.tag[int]
	println(f(5))
}
