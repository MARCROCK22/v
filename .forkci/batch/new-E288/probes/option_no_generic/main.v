type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	x := Id(1)
	o := ?Id(x)
	if v := o {
		println('${v}')
	}
	println('${o or { x }}')
}
