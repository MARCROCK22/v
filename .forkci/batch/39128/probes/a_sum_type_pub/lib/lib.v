module lib

pub type Shape = int | string

pub fn Shape.new() Shape {
	return Shape('lib')
}

pub fn f() string {
	s := Shape.new()
	return if s is string { s } else { 'int' }
}
