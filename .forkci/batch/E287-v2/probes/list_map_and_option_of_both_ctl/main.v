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

fn find(n int) ?tags.Label {
	return tags.Label{
		n: n
	}
}

fn main() {
	interfaces := [Named(Tag{1}), Tag{2}]
	structs := [tags.Label{}, tags.Label{ n: 6 }]
	println('${interfaces[1].name()} ${structs[0].n} ${structs[1].n}')
	by_name := {
		'a': tags.Label{
			n: 8
		}
	}
	named := {
		'a': Named(Tag{9})
	}
	x := by_name['a'] or { tags.Label{} }
	y := named['a'] or { Tag{0} }
	println('${x.n} ${y.name()}')
	z := by_name['b'] or { tags.Label{} }
	println(z.n)
	if v := find(2) {
		println(v.n)
	}
}
