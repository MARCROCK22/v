// No `expect`: what each compiler says of a body that is not a bool. `any(|p| p.n)` compiles on master, as C takes it for a condition.
enum Color {
	red
	green
}

@[flag]
enum Flags {
	a
	b
}

type Yes = bool

struct P {
	n     int
	name  string
	color Color
	flags Flags
	next  &P = unsafe { nil }
	yes   Yes
	opt   ?bool
	list  []int
}

fn (p P) num() int {
	return p.n
}

fn (p P) maybe() ?bool {
	return p.n > 0
}

fn (p P) result() !bool {
	return p.n > 0
}

fn num(p P) int {
	return p.n
}

fn main() {
	ps := [P{ n: 1 }, P{}]
	xs := [1, 2, 3]
	println('1 ' + ps.any(|p| p.n).str())
	println('2 ' + ps.all(|p| p.n).str())
	println('3 ' + ps.filter(|p| p.n).len.str())
	println('4 ' + ps.count(|p| p.n).str())
	println('5 ' + xs.any(|x| x).str())
	println('6 ' + xs.filter(|x| x & 1).str())
	println('7 ' + xs.count(|x| x & 1).str())
	println('8 ' + xs.count(|x| x & 2).str())
	println('9 ' + xs.count(it & 2).str())
	println('10 ' + xs.count(|x| x).str())
	println('11 ' + xs.count(it).str())
	println('12 ' + xs.filter(|x| -x).str())
	println('13 ' + ps.filter(|p| p.num()).len.str())
	println('14 ' + ps.filter(|p| num(p)).len.str())
	println('15 ' + ps.count(|p| num(p)).str())
	println('16 ' + ps.any(|p| p.color).str())
	println('17 ' + ps.any(|p| p.next).str())
	println('18 ' + ps.any(|p| p.name).str())
	println('19 ' + ps.any(|p| p.yes).str())
	println('20 ' + ps.any(|p| p.opt).str())
	println('21 ' + ps.any(|p| p.maybe()).str())
	println('22 ' + ps.any(|p| p.result()).str())
	println('23 ' + ps.any(|p| p.list).str())
	println('24 ' + ps.any(|p| p.list.len).str())
	println('25 ' + ps.any(|p| p.flags.has(.a)).str())
	println('26 ' + ps.any(|p| int(p.n)).str())
	println('27 ' + ps.count(|p| int(p.n)).str())
	println('28 ' + [u8(1), 0].any(|c| c).str())
	println('29 ' + [`a`].any(|c| c).str())
	println('30 ' + [1.5].any(|f| f).str())
	println('31 ' + ps.filter(it.n).len.str())
	println('32 ' + ps.any(|p| p.opt or { false }).str())
	println('33 ' + ps.any(|p| p.maybe() or { false }).str())
	println('34 ' + ps.any(|p| p.yes == true).str())
	println('35 ' + [Yes(true)].filter(|y| y).str())
	println('36 ' + [?bool(true)].filter(|y| y or { false }).len.str())
}
