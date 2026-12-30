import other

type Key = int

fn (i Key) str() string {
	return 'main(${int(i)})'
}

fn main() {
	b := other.box()
	println('${b.by_name}')
	println(Key(1))
}
