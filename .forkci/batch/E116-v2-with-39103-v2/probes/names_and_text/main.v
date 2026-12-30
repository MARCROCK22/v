@[generated]
module main

struct thing {
	n int
}

struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn name_of[T](x T) string {
	return T.name
}

fn main() {
	lower := Box[thing]{thing{5}}
	upper := Box[Thing]{Thing{5}}
	println(typeof(lower).name.replace('thing', 'Thing') == typeof(upper).name)
	println(name_of(lower).replace('thing', 'Thing') == name_of(upper))
	println('${lower}'.replace('thing', 'Thing') == '${upper}')
	println(typeof([lower]).name.replace('thing', 'Thing') == typeof([upper]).name)
	println(typeof(lower).name.contains('Box[') && typeof(lower).name.ends_with('thing]'))
}
