type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Ids = []Id

fn main() {
	mut x := Ids([])
	x << Id(1)
	println(x[0])
}
