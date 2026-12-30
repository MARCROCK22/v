struct Point {
	x int
	y int
}

type Value = int | string

fn pair(name string) (int, Value) {
	return name.len, Value(name + '!')
}

fn one(name string) Value {
	return Value(name + '!')
}

fn main() {
	$for field in Point.fields {
		b := one(field.name)
		if b is string {
			println(b.len)
			println(field.name)
		}
	}
}
