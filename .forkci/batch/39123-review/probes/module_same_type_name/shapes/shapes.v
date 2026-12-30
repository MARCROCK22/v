module shapes

pub struct Shape {
pub:
	n int
}

pub fn name_of[A]() string {
	return A.name
}

pub fn list[A](a A) []A {
	return [a]
}
