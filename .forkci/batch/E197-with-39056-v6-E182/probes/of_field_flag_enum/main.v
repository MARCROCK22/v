@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

struct Outer {
	v Perm
}

fn main() {
	o := Outer{
		v: Perm.read
	}
	f := o.v.tag[int]
	println(f(5))
}
