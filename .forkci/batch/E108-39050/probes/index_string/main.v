type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Tags = []Tag

fn main() {
	x := Tags([Tag('a')])
	println(x[0])
}
