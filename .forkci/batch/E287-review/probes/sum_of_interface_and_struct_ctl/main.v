import tags

interface Named {
	name() string
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag ${t.n}'
}

type Either = Named | tags.Label

fn show(e Either) string {
	return match e {
		Named { 'interface ${e.name()}' }
		tags.Label { 'struct ${e.n}' }
	}
}

fn main() {
	println(show(Named(Tag{1})))
	println(show(tags.Label{ n: 3 }))
	a := Either(tags.Label{ n: 5 })
	println('${a is tags.Label} ${a is Named}')
}
