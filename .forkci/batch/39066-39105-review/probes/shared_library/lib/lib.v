module lib

const queue = chan i32{cap: 2}
const n = u8(200)
const back = u64(n + n) + 1

@[export: 'roundtrip']
pub fn roundtrip(x i32) i32 {
	queue <- x
	return <-queue
}

@[export: 'back_value']
pub fn back_value() i32 {
	return i32(back)
}
