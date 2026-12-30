module main

pub const size = 3

pub fn twice(n int) int {
	return n * 2
}

pub fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Point {
pub:
	x int = size
}

pub fn (a Point) + (b Point) Point {
	return Point{
		x: a.x + b.x
	}
}

pub const table = {
	'a': 1
	'b': 2
}

pub type Shape = Point | int

pub fn table_of() map[string]int {
	return {
		'c': 3
	}
}

pub type Table = map[string]int

pub fn (t Table) keys() string {
	return 'own'
}

pub const named = Table({
	'q': 1
})

pub struct Box {
pub:
	k int
	v string = named.keys()
}

fn main() {
	b := Box{}
	println(b.v)
}
