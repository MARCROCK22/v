type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	o := ?Id(Id(1))
	if o != none {
		println(typeof(o).name)
	}
}
