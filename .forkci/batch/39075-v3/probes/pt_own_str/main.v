struct Named {
	mut:
	n string
}

fn (p Named) str() string {
	return '<${p.n}>'
}

fn show(mut o ?Named) {
	if o != none {
		println(o)
		println('${o}')
		println(o.str())
		println(o.n)
	}
}

fn main() {
	mut o := ?Named(Named{
			n: 'x'
		})
	show(mut o)
}
