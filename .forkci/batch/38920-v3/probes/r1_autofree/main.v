module main

struct Label {
	name string
}

fn (l Label) twice() string {
	return l.name + l.name
}

fn add(label Label) []string {
	mut names := []string{}
	names << (label).name
	names << (label).twice()
	return names
}

fn main() {
	l := Label{
		name: 'ab'.repeat(2)
	}
	println(add(l))
	println((l).name)
}
