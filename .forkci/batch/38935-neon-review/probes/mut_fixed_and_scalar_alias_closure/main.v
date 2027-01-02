type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

fn edit_fixed(mut p [2]Id, mut x Id, mut t Tag) string {
	p[0] = Id(9)
	x = Id(8)
	t = Tag('z')
	return '${p} | ${p.str().trim_left('&')} | ${x} | ${t}'
}

fn main() {
	mut p := [Id(1), Id(2)]!
	mut x := Id(3)
	mut t := Tag('a')
	println(edit_fixed(mut p, mut x, mut t))
	f := fn [mut p] () string {
		p[1] = Id(7)
		return '${p} | ${p.str().trim_left('&')}'
	}
	println(f())
}
