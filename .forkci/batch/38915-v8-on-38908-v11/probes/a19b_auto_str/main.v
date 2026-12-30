type Id = int

struct Holder[T] {
	value T
}

type IdHolder = Holder[Id]

fn main() {
	h := IdHolder{
		value: 1
	}
	println(h)
	println(h == IdHolder{ value: 1 })
}
