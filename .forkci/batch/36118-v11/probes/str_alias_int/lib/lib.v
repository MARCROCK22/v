module lib

pub type Label = int

pub fn (l Label) str() string {
	return 'lib label'
}

pub interface Anything {}

pub interface Invoker {
	invoke() string
}

pub fn name(a Anything) string {
	return a.type_name()
}

pub fn text(a Anything) string {
	return '${a}'
}

pub fn same(a Anything, b Anything) bool {
	return a == b
}

pub fn show[T](v T) string {
	return '${v}'
}

pub fn call(a Anything) string {
	return (a as Invoker).invoke()
}
