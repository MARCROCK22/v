type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Ids = []Id

fn show(x Ids) {
	println(x[0])
}

fn main() {
	show(Ids([Id(1)]))
}
