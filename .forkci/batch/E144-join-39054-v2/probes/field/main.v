type Value = int | string

struct Holder {
	v ?Value
}

struct Outer {
	h Holder
}

fn (h Holder) text() string {
	if h.v != none {
		match h.v {
			int { return 'int ${h.v}' }
			string { return 'string ${h.v}' }
		}
	}
	return 'none'
}

fn main() {
	println(Holder{ v: Value(4) }.text())
	println(Holder{ v: Value('s') }.text())
	println(Holder{}.text())
	o := Outer{
		h: Holder{
			v: Value(5)
		}
	}
	if o.h.v != none {
		if o.h.v is int {
			println('${o.h.v}')
		}
	}
}
