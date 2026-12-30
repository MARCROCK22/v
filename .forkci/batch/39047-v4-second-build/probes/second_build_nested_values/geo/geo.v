module geo

pub struct Item {
pub:
	n int = 7
}

pub struct Box {
pub:
	number int = 5
}

pub const items = [$zero(Item), Item{
	n: 3
}]
pub const sum = $zero(int) + 4
pub const names = {
	'a': $zero(string)
}
pub const box = Box{
	number: $zero(int)
}
