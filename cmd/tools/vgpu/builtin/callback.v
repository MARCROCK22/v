@[has_globals]
module builtin

// C calls function values through a small piece of code. It finds the variables of a closure
// and the startup frame, which C code does not keep in x28.
const vgpu_thunk_page = 16384
const vgpu_thunk_buckets = 1024
const vgpu_thunk_code = [u32(0xa9bf7bfc), // stp x28, x30, [sp, #-16]!
0x1001fff1, // adr x17, data, one page behind this code
0xf9400a30, // ldr x16, [x17, #16]
0xa9407231, // ldp x17, x28, [x17]
0xd63f0200, // blr x16
0xa8c17bfc, // ldp x28, x30, [sp], #16
0xd65f03c0, // ret
0xd4200020]!

__global vgpu_thunk_lock [1]u64
__global vgpu_thunk_table &u64
__global vgpu_thunk_free u64
__global vgpu_thunk_end u64
__global vgpu_thunk_pages u64

fn C.sys_icache_invalidate(start voidptr, len uint)

// vgpu_c_function returns the address by which C can call the function value f. Every value has
// one address. The low bit of f marks a closure, whose block starts with the code address.
fn vgpu_c_function(f voidptr, frame voidptr) voidptr {
	value := u64(f)
	if value == 0 {
		return f
	}
	unsafe {
		C.os_unfair_lock_lock(voidptr(&vgpu_thunk_lock[0]))
		if vgpu_thunk_end == 0 {
			vgpu_thunk_table = &u64(C.calloc(vgpu_thunk_buckets, 8))
		}
		block := if value & 1 == 1 { value - 1 } else { u64(0) }
		code := if block == 0 { value } else { *&u64(voidptr(block)) }
		bucket := int((value >> 3) ^ (value >> 13)) & (vgpu_thunk_buckets - 1)
		for at := vgpu_thunk_table[bucket]; at != 0; at = (&u64(voidptr(at)))[3] {
			if (&u64(voidptr(at)))[0] == block && (&u64(voidptr(at)))[2] == code {
				C.os_unfair_lock_unlock(voidptr(&vgpu_thunk_lock[0]))
				return voidptr(at - u64(vgpu_thunk_page))
			}
		}
		if vgpu_thunk_free == vgpu_thunk_end {
			pages := u64(C.mmap(nil, uint(vgpu_thunk_page * 2), 3, 0x1002, -1, 0))
			words := &u32(voidptr(pages))
			for i in 0 .. vgpu_thunk_page / 4 {
				words[i] = vgpu_thunk_code[i & 7]
			}
			if C.mprotect(voidptr(pages), uint(vgpu_thunk_page), 5) != 0 {
				panic('callback: no memory for code')
			}
			C.sys_icache_invalidate(voidptr(pages), uint(vgpu_thunk_page))
			// The first data of a page is the address of the page before it.
			vgpu_thunk_free = pages + u64(vgpu_thunk_page)
			*&u64(voidptr(vgpu_thunk_free)) = vgpu_thunk_pages
			vgpu_thunk_pages = pages
			vgpu_thunk_end = vgpu_thunk_free + u64(vgpu_thunk_page)
			vgpu_thunk_free += 32
		}
		// The block of a closure, the frame, the code and the next thunk of the bucket.
		data := &u64(voidptr(vgpu_thunk_free))
		data[0] = block
		data[1] = u64(frame)
		data[2] = code
		data[3] = vgpu_thunk_table[bucket]
		vgpu_thunk_table[bucket] = vgpu_thunk_free
		vgpu_thunk_free += 32
		C.os_unfair_lock_unlock(voidptr(&vgpu_thunk_lock[0]))
		return voidptr(u64(voidptr(data)) - u64(vgpu_thunk_page))
	}
}

// vgpu_v_function returns the function value for an address from C.
fn vgpu_v_function(address voidptr) voidptr {
	value := u64(address)
	page := value & ~u64(vgpu_thunk_page - 1)
	unsafe {
		mut at := *&u64(voidptr(&vgpu_thunk_pages))
		for at != 0 && at != page {
			at = *&u64(voidptr(at + u64(vgpu_thunk_page)))
		}
		if at == 0 {
			return address
		}
		data := &u64(voidptr(value + u64(vgpu_thunk_page)))
		return voidptr(if data[0] == 0 { data[2] } else { data[0] + 1 })
	}
}
