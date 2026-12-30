type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Ids = []Id

fn list() Ids {
	return [Id(1)]
}

fn main() {
	println(list()[0])
}
