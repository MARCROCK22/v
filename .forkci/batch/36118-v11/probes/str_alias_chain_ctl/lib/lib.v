module lib

pub struct Ban {
pub:
	reason string
}

pub type Label = Ban

pub fn (l Label) str() string {
	return 'lib label'
}

pub type Mid = Ban

pub fn (m Mid) str() string {
	return 'lib mid'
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
