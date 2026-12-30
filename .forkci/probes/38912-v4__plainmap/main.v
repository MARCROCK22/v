fn par(mut m map[string]int) {
	m['a'] += 2
	f := fn [mut m] () {
		m['a']++
		println(m['a'])
	}
	f()
}

fn main() {
	mut m := {
		'a': 1
	}
	par(mut m)
	f := fn [mut m] () {
		m['a'] += 2
		m['a']++
		println(m['a'])
	}
	f()
	mut all := [{
			'a': 1
		}]
	for mut x in all {
		x['a'] += 2
		x['a']++
	}
	println(all)
}
