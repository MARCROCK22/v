type Value = int | string

fn find(i int) ?Value {
	return match i {
		0 { ?Value(Value(1)) }
		1 { ?Value(Value('a')) }
		else { none }
	}
}

fn main() {
	for i in 0 .. 3 {
		v := find(i)
		if v != none {
			text := match v {
				int { 'int ${v}' }
				string { 'string ${v}' }
			}
			println(text)
		} else {
			println('none')
		}
	}
}
