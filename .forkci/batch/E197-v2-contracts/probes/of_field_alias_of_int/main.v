type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

struct Outer {
	v Id
}

fn main() {
	o := Outer{
		v: Id(3)
	}
	f := o.v.tag[int]
	println(f(5))
}
