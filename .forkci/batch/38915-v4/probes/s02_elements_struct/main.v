struct Pt {
	x int
}

type P2 = Pt
type P3 = P2

fn (p P3) show() string {
	return 'P' + p.x.str()
}

fn (p P3) str() string {
	return 'p' + p.x.str()
}

fn (a P3) < (b P3) bool {
	return a.x < b.x
}

fn (a P3) == (b P3) bool {
	return a.x % 2 == b.x % 2
}

fn main() {
	xs := [P3(Pt{2}), P3(Pt{1})]
	println('1 ' + xs.map(it.x).str())
	println('2 ' + xs.map(it.show()).join(' '))
	println('3 ' + xs.map(it.str()).join(' '))
	println('4 ' + xs.map('${it}').join(' '))
	println('5 ' + xs.sorted().map(it.x).str())
	println('6 ' + xs.sorted(a.x < b.x).map(it.x).str())
	println('7 ' + xs.sorted(a < b).map(it.x).str())
	println('8 ' + xs.filter(it.x > 1).len.str())
	println('9 ' + xs.any(it == P3(Pt{4})).str())
	println('10 ' + xs.count(it.x == 1).str())
	println('11 ' + xs.map(it).len.str())
	println('12 ' + xs.map(|p| p.show()).join(' '))
	println('13 ' + xs.map(Pt(it).x).str())
}
