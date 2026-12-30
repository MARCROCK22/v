struct Host {
	n int
}

fn (v Host) tag[T](x T) string {
	return '${v.n}:${x}'
}

struct Outer {
	v Host
}

fn main() {
	o := Outer{
		v: Host{3}
	}
	f := o.v.tag[int]
	println(f(5))
}
