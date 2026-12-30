import m

const both = if m.found && m.Version{2, 0} !in [m.Version{1, 0}] { m.text + '!' } else { '' }

fn main() {
	println(both)
}
