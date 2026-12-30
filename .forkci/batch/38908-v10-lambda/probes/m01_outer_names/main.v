struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

fn main() {
	w := W{1}
	xs := [3, 1, 2]
	it := 'abc'
	a, b := 'x', 'xyz'
	words := ['to', 'three']
	println('1 ' + xs.map(|x| x + it.len).str())
	println('2 ' + xs.any(|x| x == it.len).str())
	println('3 ' + xs.all(|x| x < it.len).str())
	println('4 ' + xs.filter(|x| x < it.len).str())
	println('5 ' + xs.count(|x| x < it.len).str())
	println('6 ' + xs.sorted(|x, y| x * b.len < y * b.len).str())
	println('7 ' + xs.sorted(|x, y| x + a.len > y + a.len).str())
	println('8 ' + xs.map(|x| w.of(x) + it.len).str())
	println('9 ' + xs.filter(|x| w.of(x) < b.len).str())
	println('10 ' + [1, 2]!.map(|x| x + it.len).str())
	println('11 ' + words.map(xs.map(|x| x + it.len)).str())
	println('12 ' + words.filter(xs.any(|x| x == it.len)).str())
	println('13 ' + words.map(|it| xs.map(|x| x + it.len)).str())
	println('14 ' + xs.map(|it| it + 1).str())
	println('15 ' + xs.sorted(|b, a| b < a).str())
	println('16 ' + xs.map(|x| xs.map(it + x).len + it.len).str())
}
