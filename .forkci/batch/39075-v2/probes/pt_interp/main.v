fn show(mut o ?[]int) {
	if o != none {
		println('${o} ${o.len} ${o}')
		s := '${o}'
		println(s + '!')
		mut t := 'a'
		t += '${o}'
		println(t)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
