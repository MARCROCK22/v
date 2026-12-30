type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Ids = []Id

type More = Ids

fn main() {
	x := More([Id(1)])
	println(x[0])
}
