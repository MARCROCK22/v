import boxes
import crates

struct Local {
	size  int
	name  string
	words []string
}

fn main() {
	sizes := Local{
		size: 99
		name: 'local'
	}
	println('${boxes.Box{}.n} ${crates.Crate{}.n}')
	println(sizes.size)
}
