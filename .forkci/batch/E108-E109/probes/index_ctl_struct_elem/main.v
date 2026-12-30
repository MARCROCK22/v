type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

struct P {
	x int
}

fn (p P) str() string {
	return 'P ${p.x}'
}

type Ps = []P

fn main() {
	x := Ps([P{1}])
	println(x[0])
}
