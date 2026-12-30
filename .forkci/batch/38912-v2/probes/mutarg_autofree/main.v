struct Named {
mut:
	name string
	tags []string
}

fn set(mut o ?Named, by string) {
	o = Named{
		name: by.repeat(3)
		tags: [by.repeat(2)]
	}
}

fn text(o ?Named) string {
	n := o or { return 'none' }
	return '${n.name} ${n.tags}'
}

fn main() {
	mut all := [?Named(Named{
		name: 'a'.repeat(2)
	}), ?Named(none)]
	for mut o in all {
		if o != none {
			set(mut o, 'b')
			println(o.name)
		}
	}
	println(all.map(text(it)))
	mut o := ?Named(Named{
		name: 'c'.repeat(2)
	})
	f := fn [mut o] () {
		if o != none {
			set(mut o, 'd')
			println(o.name)
		}
		println(text(o))
	}
	f()
	f()
	println(text(o))
}
