import os as field

struct Item {
	a int
	b string
}

type Value = int | string

fn fields[T]() {
	$for f in T.fields {
		v := $zero(f.typ)
		println('${f.name} ${typeof(v).name}')
	}
	$for field in T.fields {
		v := $zero(field.typ)
		println('${field.name} "${v}"')
	}
}

fn variants[T]() {
	$for v in T.variants {
		x := $zero(v.typ)
		println(typeof(x).name)
	}
}

fn main() {
	_ = field.args
	fields[Item]()
	variants[Value]()
}
