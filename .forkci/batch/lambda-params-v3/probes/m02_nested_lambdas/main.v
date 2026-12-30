struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

struct Item {
	id int
}

fn main() {
	w := W{1}
	groups := [[Item{7}, Item{3}], [Item{8}, Item{1}], [Item{9}, Item{2}]]
	println('1 ' + groups.sorted(|a, b| a.sorted(|a, y| a.id < y.id && b.len > 0)[0].id < b.sorted(|x, b| x.id < b.id && a.len > 0)[0].id).map(it[0].id).str())
	println('2 ' + groups.filter(|a| a.any(|b| b.id == a.len + 1)).map(it[0].id).str())
	println('3 ' + groups.filter(|b| b.sorted(|x, y| x.id * b.len < y.id * b.len)[0].id == 1).len.str())
	println('4 ' + groups.map(|a| a.count(|b| b.id > a.len)).str())
	println('5 ' + groups.any(|a| a.all(|b| b.id > a.len)).str())
	println('6 ' + groups.sorted(|a, b| a.map(|a| a.id + b.len)[1] < b.map(|b| b.id + a.len)[1]).map(it[0].id).str())
	println('7 ' + groups.sorted(|a, b| w.of(a.sorted(|a, y| w.of(a.id) < w.of(y.id) && b.len > 0)[0].id) < w.of(b[1].id)).map(it[0].id).str())
	println('8 ' + groups.filter(|it| it.any(|x| x.id == it.len)).map(it[0].id).str())
	println('9 ' + groups.filter(it.any(|x| x.id == it.len)).map(it[0].id).str())
}
