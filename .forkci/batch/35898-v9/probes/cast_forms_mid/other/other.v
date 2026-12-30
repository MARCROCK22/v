module other

pub type Value = bool | string

pub type Item = string | int

pub type Id = string | int

pub type Color = string | int

pub type Box[T] = string | T

pub fn touch() string {
	return '${Value('v')}${Item('i')}'
}
