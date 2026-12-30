module geo

pub const (
	first  = $zero(int)
	second = 3
	third  = $zero(string)
)

const hidden = $zero(int)

pub fn hidden_value() int {
	return hidden
}
