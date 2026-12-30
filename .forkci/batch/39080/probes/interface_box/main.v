type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Key = Id

type Plain = int

interface Any {}

struct Box {
	id Id
	key Key
	all map[string]Id
}

fn show(a Any) {
	println(a)
}

fn main() {
	show(Id(1))
	show([Id(1)])
	show({
		'a': Id(1)
	})
	show({
		'a': 1
	})
	show({
		'a': 'b'
	})
	show({
		'a': Plain(2)
	})
	show(Box{
		id: Id(1)
		key: Key(2)
	})
	println('done')
}
