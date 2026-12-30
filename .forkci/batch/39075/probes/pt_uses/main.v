fn show(mut o ?[]int) {
	if o != none {
		println(o.map(it * 2))
		println(o.filter(it > 1))
		for v in o {
			println('${v}')
		}
		println(2 in o)
		println(o == [1, 2, 3])
		assert o == [1, 2, 3]
		assert o.len == 3, '${o}'
	}
}

fn main() {
	mut o := ?[]int([1, 2, 3])
	show(mut o)
}
