type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Rows = [][]Id

fn main() {
	x := Rows([[Id(1)]])
	println(x[0][0])
	println(x[0])
}
