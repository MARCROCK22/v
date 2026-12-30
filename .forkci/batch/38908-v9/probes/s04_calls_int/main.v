type Id = int
type Number = int
type Score = Number

fn (i Id) str() string {
	return 'I' + int(i).str()
}

fn (i Id) twice() Id {
	return Id(int(i) * 2)
}

fn (a Id) < (b Id) bool {
	return int(a) > int(b)
}

fn (s Score) str() string {
	return 'S' + int(s).str()
}

fn (s Score) twice() Score {
	return Score(int(s) * 2)
}

fn (a Score) < (b Score) bool {
	return int(a) > int(b)
}

struct Holder[T] {
	arr []T
}

fn (h Holder[T]) all() []T {
	return h.arr
}

fn show(s Score) string {
	return 'show ' + s.str()
}

fn main() {
	h := Holder[Id]{[Id(2), 3, 1]}
	s := Holder[Score]{[Score(2), 3, 1]}
	println('1 ' + h.all().map(it.str()).join(' '))
	println('2 ' + h.all().map('${it}').join(' '))
	println('3 ' + h.all().map(it.twice()).str())
	println('4 ' + h.all().map(it).str())
	println('5 ' + h.all().map(int(it) + 1).str())
	println('6 ' + h.all().map(it * 2).str())
	println('7 ' + h.all().filter(int(it) > 1).str())
	println('8 ' + h.all().filter(it == 2).str())
	println('9 ' + h.all().any(it == 3).str())
	println('10 ' + h.all().any(it < 2).str())
	println('11 ' + h.all().sorted().str())
	println('12 ' + h.all().sorted(a < b).str())
	println('13 ' + h.all().sorted(b < a).str())
	println('14 ' + h.all().map(|x| x.str()).join(' '))
	println('15 ' + h.all().map(|x| x.twice()).str())
	println('16 ' + h.all().any(|x| x == 1).str())
	println('17 ' + h.all().map([it]).str())
	println('18 ' + h.all().map(typeof(it).name).str())
	println('19 ' + s.all().map(it.str()).join(' '))
	println('20 ' + s.all().map('${it}').join(' '))
	println('21 ' + s.all().map(it.twice()).str())
	println('22 ' + s.all().map(it).str())
	println('23 ' + s.all().map(int(it) + 1).str())
	println('24 ' + s.all().map(it * 2).str())
	println('25 ' + s.all().filter(int(it) > 1).str())
	println('26 ' + s.all().filter(it == 2).str())
	println('27 ' + s.all().any(it == 3).str())
	println('28 ' + s.all().any(it < 2).str())
	println('29 ' + s.all().sorted().str())
	println('30 ' + s.all().sorted(a < b).str())
	println('31 ' + s.all().sorted(b < a).str())
	println('32 ' + s.all().map(|x| x.str()).join(' '))
	println('33 ' + s.all().map(|x| x.twice()).str())
	println('34 ' + s.all().any(|x| x == 1).str())
	println('35 ' + s.all().map([it]).str())
	println('36 ' + s.all().map(typeof(it).name).str())
	println('37 ' + s.all().map(show(it)).str())
}
