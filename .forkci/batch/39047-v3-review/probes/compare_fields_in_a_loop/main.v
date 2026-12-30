struct Inner {
	n int
}

struct Row {
	name  string
	age   int
	ok    bool
	inner Inner
	tags  []string
}

fn empty_fields[T](row T) []string {
	mut names := []string{}
	$for field in T.fields {
		if row.$(field.name) == $zero(field.typ) {
			names << field.name
		}
	}
	return names
}

fn main() {
	println(empty_fields(Row{}))
	println(empty_fields(Row{
		name: 'a'
		ok:   true
	}))
	println(empty_fields(Row{
		inner: Inner{1}
		tags:  ['x']
	}))
}
