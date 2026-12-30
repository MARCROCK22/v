fn run(n int) {
	mut o := ?map[string]string({
			'a': 'a'.repeat(2)
		})
	f := fn [mut o] (n int) {
		if o != none {
			for i in 0 .. n {
				o['a'] += 'b'.repeat(i + 1)
				o['k${i}'] = o['a'] + 'c'
			}
			println(o['a'])
			println(o['k1'])
		}
	}
	f(n)
}

fn main() {
	run(3)
}
