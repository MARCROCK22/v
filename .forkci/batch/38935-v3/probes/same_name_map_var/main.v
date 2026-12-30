import other

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

struct Item {
	s string
}

fn (i Item) str() string {
	return 'main item ${i.s}'
}

fn main() {
	b := other.box()
	m := b.by_name
	println('${m} ${m.str()}')
	println(Id(1))
	println(Item{'x'})
}
