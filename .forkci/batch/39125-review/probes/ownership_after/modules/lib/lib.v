module lib

struct Buffer {
	data []u8
}

struct Slot['a] {
	data &'a []u8
}

fn (buffer &'a Buffer) slot['a]() Slot['a] {
	return Slot['a]{
		data: &buffer.data
	}
}

pub fn count() int {
	buffer := Buffer{
		data: [u8(1), 2, 3]
	}
	slot := buffer.slot()
	return slot.data.len
}

// helper returns the number of the WORD
fn helper() int {
	return 1
}

spec fn bounded(x u32) bool {
	return x < 100
}

pub fn risky(x u32) u32
	requires
		bounded(x)
{
	return x
}
