struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

struct User {
	age  int
	name string
}

fn listed[S, T](s S) []Vec[T] {
	$for field in S.fields {
		if field.name == 'name' {
			return [vec(T(1.0), T(2.5))]
		}
	}
	return []
}

fn main() {
	println(listed[User, f32](User{})[0].y)
	println(listed[User, f64](User{})[0].y)
}
