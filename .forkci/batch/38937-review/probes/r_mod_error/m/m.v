module m

pub struct Box {
pub:
	k int
	v IError = error('x')
}
