import keys

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	keys.show()
	println(Id(4))
}
