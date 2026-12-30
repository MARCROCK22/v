type Number = int
type Score = Number

fn (s Score) str() string {
	return 'S' + int(s).str()
}

fn (a Score) < (b Score) bool {
	return int(a) > int(b)
}

fn (s Score) twice() Score {
	return Score(int(s) * 2)
}

fn name[U](_ U) string {
	return U.name
}

fn show(s Score) string {
	return 'show ' + s.str()
}

fn main() {
	xs := [Score(2), Score(3), Score(1)]
	xss := [xs, [Score(4)]]
	fixed := [Score(2), Score(1)]!
	println('1 ' + xs.map(it.str()).join(' '))
	println('2 ' + xs.map('${it}').join(' '))
	println('3 ' + xs.map(it.twice()).str())
	println('4 ' + xs.map(show(it)).join(' '))
	println('5 ' + xs.map(show).join(' '))
	println('6 ' + xs.map(it).str())
	println('7 ' + xs.map(it + Score(1)).str())
	println('8 ' + xs.map(int(it) + 1).str())
	println('9 ' + xs.map(it * 2).str())
	println('10 ' + xs.filter(it > Score(1)).str())
	println('11 ' + xs.filter(it == Score(2)).str())
	println('12 ' + xs.filter(it != Score(2)).len.str())
	println('13 ' + xs.any(it == Score(3)).str())
	println('14 ' + xs.all(it < Score(4)).str())
	println('15 ' + xs.count(it < Score(3)).str())
	println('16 ' + xs.sorted().str())
	println('17 ' + xs.sorted(a < b).str())
	println('18 ' + xs.sorted(b < a).str())
	println('19 ' + xs.map(|x| x.str()).join(' '))
	println('20 ' + xs.map(|x| x.twice()).str())
	println('21 ' + xs.any(|x| x == Score(1)).str())
	println('22 ' + xss.map(it.map(it.str()).join(',')).join(' '))
	println('23 ' + xss.map(it.len).str())
	println('24 ' + xs.map(name(it)).join(' '))
	println('25 ' + xs.map([it]).str())
	println('26 ' + xs.map({'a': it}).len.str())
	println('27 ' + xs.index(Score(3)).str())
	println('28 ' + xs.contains(Score(3)).str())
	println('29 ' + xs.reverse().map(it.str()).join(' '))
	println('30 ' + xs.map(it.str() + it.twice().str()).join(' '))
	println('31 ' + fixed.map(it.str()).join(' '))
	println('32 ' + fixed.any(it == Score(2)).str())
	println('33 ' + xs.map(fn (x Score) string { return x.str() }).join(' '))
	println('34 ' + xs.filter(it.twice() > Score(2)).map(it.str()).join(' '))
	println('35 ' + xs[1..].map(it.str()).join(' '))
	println('36 ' + xs.map(if it > Score(1) { it } else { Score(0) }).str())
	println('37 ' + xs.map(it in [Score(1), Score(2)]).str())
	for _ in 0 .. 1 {
		mut ys := xs.clone()
		ys.sort()
		println('sort ' + ys.str())
	}
	for _ in 0 .. 1 {
		mut zs := xs.clone()
		zs.sort(a > b)
		println('sort2 ' + zs.str())
	}
}
