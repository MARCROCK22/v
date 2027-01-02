type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn opt() ?Id {
	return Id(1)
}

fn main() {
	if o := opt() {
		println(typeof(o).name)
	}
}
