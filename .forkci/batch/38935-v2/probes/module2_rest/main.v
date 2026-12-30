import other

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	println(other.list())
	println('${other.by()} ${other.pair()}')
	b := other.box()
	println('${b.ids} ${b.by} ${b.pair}')
	println(other.box().ids)
	x := other.by()
	println('${x}')
	println([Id(5)])
	other.show()
	println('done')
}
