module other

pub type ValueX = bool | string

pub type ItemX = string | int

pub type IdX = string | int

pub type ColorX = string | int

pub type BoxX[T] = string | T

pub fn touch() string {
	return '${ValueX('v')}${ItemX('i')}'
}
