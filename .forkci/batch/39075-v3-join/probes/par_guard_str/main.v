struct Doc {
mut:
	list []int
}

fn show(mut o ?Doc) string {
	if o == none {
		return 'none'
	}
	o.list << 2
	return '${o.str() == '${o}'} ${o.list} ${o.list.str()}'
}

fn main() {
	mut o := ?Doc(Doc{
		list: [1]
	})
	println(show(mut o))
	mut empty := ?Doc(none)
	println(show(mut empty))
}
