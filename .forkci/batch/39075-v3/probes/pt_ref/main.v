struct Named {
	mut:
	n string
	list []int = [3]
}

fn show(mut o ?&Named) {
	if o != none {
		println('${o.n} ${o.list}')
		println(o.list)
	}
}

fn main() {
	mut o := ?&Named(&Named{
			n: 'x'
		})
	show(mut o)
}
