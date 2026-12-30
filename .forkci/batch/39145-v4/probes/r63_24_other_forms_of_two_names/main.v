struct Point {
	x  int
	yy int
}

fn (p Point) one() int {
	return p.x
}

fn (p Point) two() int {
	return p.yy
}

fn first(name string) ?string {
	if name == '' {
		return none
	}
	return name
}

fn find(name string) ?(int, string) {
	if name == '' {
		return none
	}
	return name.len, name.to_upper()
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	$for field in Point.fields {
		_, _ := pair(field.name)
		_, _ := pair(field.name)
		a, mut b := pair(field.name)
		b += '!'
		println('${a} ${b}')
		{
			_, c := pair(field.name)
			println(c)
		}
		{
			_, c := pair(field.name + 'z')
			println(c)
		}
		$if field.name == 'x' {
			_, d := pair(field.name)
			println(d)
		} $else {
			_, d := pair(field.name + 'e')
			println(d)
		}
	}
}
