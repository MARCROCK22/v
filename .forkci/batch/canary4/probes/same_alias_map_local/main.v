import other

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	b := other.box()
	m := b.by_name.clone()
	println('${m}')
	println(Id(1))
}
