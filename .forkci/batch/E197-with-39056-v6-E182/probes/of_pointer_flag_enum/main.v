@[flag]
enum Perm {
	read
	write
}

fn (v Perm) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn main() {
	v := Perm.read
	p := &v
	f := p.tag[int]
	println(f(5))
}
