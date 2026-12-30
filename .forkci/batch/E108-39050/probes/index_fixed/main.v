type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Pair = [2]Id

fn main() {
	x := Pair([Id(1), Id(2)]!)
	println(x[0])
}
