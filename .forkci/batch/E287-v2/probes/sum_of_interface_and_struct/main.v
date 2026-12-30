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

type Either = Named | tags.Named

fn show(e Either) string {
	return match e {
		Named { 'interface ${e.name()}' }
		tags.Named { 'struct ${e.n}' }
	}
}

fn main() {
	println(show(Named(Tag{1})))
	println(show(tags.Named{ n: 3 }))
	a := Either(tags.Named{ n: 5 })
	println('${a is tags.Named} ${a is Named}')
}
