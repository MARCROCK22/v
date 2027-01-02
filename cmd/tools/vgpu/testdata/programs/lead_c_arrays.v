#include <sys/uio.h>

struct C.iovec {
mut:
	iov_base voidptr
	iov_len  uint
}

fn C.writev(fd int, iov &C.iovec, count int) int

struct Span {
	name string
mut:
	part C.iovec
}

fn total(parts []C.iovec) int {
	mut sum := 0
	for part in parts {
		sum += int(part.iov_len)
	}
	return sum
}

fn main() {
	words := ['one ', 'two ', '', 'three ', 'four\n']
	mut parts := []C.iovec{cap: 2}
	for word in words {
		if word.len > 0 {
			parts << C.iovec{
				iov_base: word.str
				iov_len:  uint(word.len)
			}
		}
	}
	println('${parts.len} ${total(parts)} ${sizeof(C.iovec)}')
	C.writev(1, unsafe { &parts[0] }, parts.len)
	C.writev(1, unsafe { &parts[2] }, 2)
	parts[2].iov_base = unsafe { voidptr(&u8(parts[2].iov_base) + 2) }
	parts[2].iov_len -= 2
	parts[1].iov_len = 1
	C.writev(1, unsafe { &parts[1] }, parts.len - 1)
	mut first := parts[0]
	first.iov_len = 99
	other := parts.clone()
	parts[0].iov_len++
	println('${parts[0].iov_len} ${first.iov_len} ${other[0].iov_len} ${total(parts[1..])}')
	parts[1] = parts[3]
	parts.delete(0)
	mut span := Span{
		name: 'x'
		part: parts[1]
	}
	span.part.iov_len = 7
	again := span
	span.part.iov_len += 2
	println('${span.name} ${span.part.iov_len} ${again.part.iov_len} ${parts[1].iov_len}')
	println('${parts.len} ${parts[0].iov_len} ${parts.last().iov_len} ${total(parts)}')
}
