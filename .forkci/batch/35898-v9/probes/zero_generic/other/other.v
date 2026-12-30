module other

pub type Value = string | int
pub type Kind = string | int
pub type Face = string | int
pub type Nums = string | int
pub type Table = string | int
pub type Fix = string | int
pub type Ali = string | int
pub type Real = string | int
pub type RealAli = string | int
pub type BoxInt = string | int
pub type Opts = string | int
pub type Own = string | int
pub type OwnReal = string | int
pub type Error = string | int
pub type Box[T] = string | T

pub fn touch() string {
	a := Value('v')
	b := Real('r')
	return '${a}${b}'
}
