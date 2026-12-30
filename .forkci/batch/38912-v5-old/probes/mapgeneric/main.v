fn add[T](mut o ?map[string]T, x T) {
	if o != none {
		o['a'] += x
	}
	f := fn [mut o, x] () {
		if o != none {
			o['a'] += x
			println(o['a'])
		}
	}
	f()
}

fn each[T](mut l []?map[string]T, x T) {
	for mut o in l {
		if o != none {
			o['a'] += x
			println(o['a'])
		}
	}
}

fn main() {
	mut o := ?map[string]int({
			'a': 1
		})
	add(mut o, 2)
	mut l := [?map[string]string({
				'a': 'a'
			})]
	each(mut l, 'b')
}
