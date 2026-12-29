module other

// every name here collides with a declaration of `value` or of main
pub type Value = string | int
pub type Kind = string | int
pub type Face = string | int
pub type Nums = string | int
pub type Table = string | int
pub type Ali = string | int
pub type Real = string | int
pub type Own = string | int
pub type OwnKind = string | int
pub type OwnNums = string | int
pub type OwnReal = string | int
pub type Box[T] = string | T

pub fn touch() string {
	a := Value('v')
	b := Kind('k')
	c := Real('r')
	return '${a}${b}${c}'
}
