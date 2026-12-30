import other

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	b := other.box()
	println(b.by.str())
	println('done')
}
