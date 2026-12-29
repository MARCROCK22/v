module other

pub type ZValue = string | int
pub type ZKind = string | int
pub type ZFace = string | int
pub type ZNums = string | int
pub type ZTable = string | int
pub type ZFix = string | int
pub type ZAli = string | int
pub type ZReal = string | int
pub type ZRealAli = string | int
pub type ZBoxInt = string | int
pub type ZOpts = string | int
pub type ZOwn = string | int
pub type ZOwnReal = string | int
pub type ZError = string | int
pub type ZBox[T] = string | T

pub fn touch() string {
	a := ZValue('v')
	b := ZReal('r')
	return '${a}${b}'
}
