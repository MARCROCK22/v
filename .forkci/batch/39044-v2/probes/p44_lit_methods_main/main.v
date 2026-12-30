fn main() {
	mut names := ['a', 'b']
	for mut n in names {
		println([n].str())
		println([n].join('-'))
		println([n, 'z'].join('-'))
		println([n].reverse())
		println([n, 'z'].reverse())
		println([n].clone())
		println([n] == ['a'])
		println('a' in [n])
		println([n].contains('a'))
		println([n].index('b'))
		println([n][0])
		println([n].first())
		println([n].len)
		println([n].map(it + '!'))
		println([n].filter(it != 'a'))
		for s in [n] {
			println(s)
		}
	}
	mut a := [1, 2]
	for mut x in a {
		println([x, 9].reverse())
		println([x].clone())
		println([x] == [1])
		println(1 in [x])
		println([x].index(2))
		println([x][0] + [x, 9].last())
		println([x, 9].map(it + 1))
		for v in [x, x] {
			println(v + 1)
		}
	}
}
