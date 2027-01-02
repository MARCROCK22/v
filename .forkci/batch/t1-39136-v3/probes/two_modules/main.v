import ids
import keys

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	ids.show()
	keys.show()
	println(Id(4))
	println(ids.Id(5))
	println(keys.Id(6))
}
