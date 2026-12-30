import source

fn main() {
	if source.maybe == none {
		println('none')
	} else if source.maybe != none {
		println('yes')
	}
	if source.maybe == none {
		println('none')
	} else if v := source.maybe {
		println(v)
	}
}
