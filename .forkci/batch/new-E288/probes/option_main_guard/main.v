type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn guard[T](x T) {
	o := ?T(x)
	if v := o {
		println('${v}')
		println(v)
	}
}

fn unwrap[T](x T) {
	o := ?T(x)
	println('${o or { x }}')
	v := o or { return }
	println(v)
}

fn main() {
	guard(Id(1))
	unwrap(Id(2))
}
