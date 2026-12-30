module m

const size = 3

pub struct Box {
pub:
	k int
	v string = '${if size > 2 { 'a' } else { 'b' }}'
}
