type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Ids = []Id

fn main() {
	x := Ids([Id(1)])
	println(typeof(x[0]).name)
}
