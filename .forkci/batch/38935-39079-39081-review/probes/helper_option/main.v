type Id = int

fn hidden(i Id) string {
	return 'h' + int(i).hex()
}

fn (i Id) str() string {
	return hidden(i)
}

fn opt() ?Id {
	return Id(10)
}

fn main() {
	o := opt()
	if o != none {
		println(o)
	}
}
