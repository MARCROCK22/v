type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

struct Box {
	id Id
}

fn main() {
	x := Id(4)
	println(x)
	println('${x}')
	println(Id(5))
	println(Box{
		id: x
	})
}
