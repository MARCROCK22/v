import near

struct P {
	a int
	b string
}

fn main() {
	$for field in P.fields {
		f := near.name_of[int]
		println(field.name + ' ' + f(1))
	}
}
