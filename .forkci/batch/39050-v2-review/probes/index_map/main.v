type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Dict = map[string]Id

fn main() {
	x := Dict({
		'a': Id(1)
	})
	println(x['a'])
}
