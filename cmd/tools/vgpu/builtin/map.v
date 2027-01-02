module builtin

// Maps with keys of one word: a number, or the address of a string. The entries are in a list
// in insertion order. A map with more than a few entries also has an index: a table with the
// address of an entry at the place that its hash gives, or at the next free one, and the upper
// bits of the hash above the address. Only the functions that add an entry change the index, so
// threads can read a map at the same time.

// Compiled code reads the first two words.
struct VgpuMap {
mut:
	first &VgpuMapEntry = unsafe { nil }
	count u64
	last  &VgpuMapEntry = unsafe { nil }
	index &u64          = unsafe { nil }
	mask  u32
	// The places of the index that are not empty, and above them whether the keys are strings.
	used u32
}

// Compiled code reads all fields. A deleted entry is its own previous one, and its next entry
// stays for loops that are at the deleted one.
struct VgpuMapEntry {
mut:
	key      u64
	value    u64
	next     &VgpuMapEntry = unsafe { nil }
	previous &VgpuMapEntry = unsafe { nil }
}

const vgpu_map_text = u32(0x80000000)
const vgpu_map_deleted = u64(1) // the place of a deleted entry in the index
const vgpu_map_plain_entries = u64(8)
const vgpu_map_factor = u64(0x9e3779b97f4a7c15)

fn vgpu_map_hash(key u64, text bool) u64 {
	mut hash := key
	if text {
		len := u64(unsafe { *(&u32(voidptr(key - 4))) })
		hash = len
		if len >= 8 {
			last := key + len - 8
			mut at := key
			for at < last {
				hash = (hash ^ unsafe { *(&u64(voidptr(at))) }) * vgpu_map_factor
				hash ^= hash >> 32
				at += 8
			}
			hash ^= unsafe { *(&u64(voidptr(last))) }
		} else {
			mut word := u64(0)
			for at in key .. key + len {
				word = word << 8 | u64(unsafe { *(&u8(voidptr(at))) })
			}
			hash ^= word << 8
		}
	}
	hash *= vgpu_map_factor
	return hash ^ hash >> 32
}

fn vgpu_map_same(a u64, b u64, text bool) bool {
	if a == b {
		return true
	}
	if !text {
		return false
	}
	unsafe {
		len := *(&u32(voidptr(a - 4)))
		return len == *(&u32(voidptr(b - 4))) && C.memcmp(voidptr(a), voidptr(b), len) == 0
	}
}

// vgpu_map_find returns the entry with a key, or nil.
fn vgpu_map_find(key u64, table &VgpuMap, text bool) &VgpuMapEntry {
	if isnil(table.index) {
		mut entry := table.first
		for !isnil(entry) && !vgpu_map_same(key, entry.key, text) {
			entry = entry.next
		}
		return entry
	}
	return vgpu_map_lookup(key, table, text, vgpu_map_hash(key, text))
}

fn vgpu_map_lookup(key u64, table &VgpuMap, text bool, hash u64) &VgpuMapEntry {
	mask := u64(table.mask)
	mut slot := hash & mask
	for {
		place := unsafe { table.index[slot] }
		if place == 0 {
			break
		}
		if place >> 48 == hash >> 48 && place != vgpu_map_deleted {
			entry := unsafe { &VgpuMapEntry(voidptr(place << 16 >> 16)) }
			if vgpu_map_same(key, entry.key, text) {
				return entry
			}
		}
		slot = (slot + 1) & mask
	}
	return unsafe { nil }
}

// vgpu_map_slot returns the entry with a key, which it adds if it is missing.
fn vgpu_map_slot(key u64, table &VgpuMap, text bool) &VgpuMapEntry {
	if isnil(table.index) {
		entry := vgpu_map_find(key, table, text)
		return if isnil(entry) { vgpu_map_add(key, table, text) } else { entry }
	}
	hash := vgpu_map_hash(key, text)
	entry := vgpu_map_lookup(key, table, text, hash)
	return if isnil(entry) { vgpu_map_append(table, key, text, hash) } else { entry }
}

// vgpu_map_add adds the entry of a key that the map does not have.
fn vgpu_map_add(key u64, table &VgpuMap, text bool) &VgpuMapEntry {
	hash := if isnil(table.index) { u64(0) } else { vgpu_map_hash(key, text) }
	return vgpu_map_append(table, key, text, hash)
}

// vgpu_map_append needs the hash only for a map with an index.
fn vgpu_map_append(table &VgpuMap, key u64, text bool, hash u64) &VgpuMapEntry {
	mut entry := unsafe { &VgpuMapEntry(C.malloc(sizeof(VgpuMapEntry))) }
	entry.key = key
	entry.value = 0
	vgpu_map_link(table, entry)
	if isnil(table.index) {
		if table.count > vgpu_map_plain_entries {
			vgpu_map_grow(table, text)
		}
	} else if (u64(table.used & ~vgpu_map_text) + 1) * 4 > (u64(table.mask) + 1) * 3 {
		vgpu_map_grow(table, text)
	} else {
		vgpu_map_enter(table, entry, hash)
	}
	return entry
}

// vgpu_map_link puts an entry at the end of the list.
fn vgpu_map_link(header &VgpuMap, added &VgpuMapEntry) {
	mut table := unsafe { header }
	mut entry := unsafe { added }
	entry.next = unsafe { nil }
	entry.previous = table.last
	if isnil(table.last) {
		table.first = entry
	} else {
		mut last := table.last
		last.next = entry
	}
	table.last = entry
	table.count++
}

// vgpu_map_enter puts an entry in the index.
fn vgpu_map_enter(header &VgpuMap, entry &VgpuMapEntry, hash u64) {
	mut table := unsafe { header }
	mask := u64(table.mask)
	mut slot := hash & mask
	unsafe {
		for table.index[slot] != 0 {
			slot = (slot + 1) & mask
		}
		table.index[slot] = u64(voidptr(entry)) | hash >> 48 << 48
	}
	table.used++
}

// vgpu_map_grow builds a new index with room for the entries to grow by half.
fn vgpu_map_grow(header &VgpuMap, text bool) {
	mut table := unsafe { header }
	mut slots := u64(32)
	for slots < 2 * table.count {
		slots *= 2
	}
	unsafe { C.free(table.index) }
	table.index = unsafe { &u64(C.calloc(slots, 8)) }
	table.mask = u32(slots - 1)
	table.used = if text { vgpu_map_text } else { u32(0) }
	mut entry := table.first
	for !isnil(entry) {
		vgpu_map_enter(table, entry, vgpu_map_hash(entry.key, text))
		entry = entry.next
	}
}

// vgpu_map_delete removes the entry of a key from the map.
fn vgpu_map_delete(key u64, header &VgpuMap, text bool) {
	mut table := unsafe { header }
	mut entry := vgpu_map_find(key, table, text)
	if isnil(entry) {
		return
	}
	if !isnil(table.index) {
		mask := u64(table.mask)
		mut slot := vgpu_map_hash(key, text) & mask
		unsafe {
			for table.index[slot] << 16 >> 16 != u64(voidptr(entry)) {
				slot = (slot + 1) & mask
			}
			table.index[slot] = vgpu_map_deleted
		}
	}
	mut previous := entry.previous
	mut next := entry.next
	if isnil(previous) {
		table.first = next
	} else {
		previous.next = next
	}
	if isnil(next) {
		table.last = previous
	} else {
		next.previous = previous
	}
	entry.previous = entry
	table.count--
}

// vgpu_map_clear removes all entries.
fn vgpu_map_clear(header &VgpuMap) {
	mut table := unsafe { header }
	mut entry := table.first
	for !isnil(entry) {
		next := entry.next
		entry.previous = entry
		entry = next
	}
	unsafe { C.free(table.index) }
	table.first = unsafe { nil }
	table.count = 0
	table.last = unsafe { nil }
	table.index = unsafe { nil }
	table.mask = 0
	table.used = 0
}

// vgpu_map_clone returns a map with the same entries in the same order.
fn vgpu_map_clone(table &VgpuMap) &VgpuMap {
	mut copy := unsafe { &VgpuMap(C.calloc(1, sizeof(VgpuMap))) }
	if table.count == 0 {
		return copy
	}
	// Entries are never freed, so they can share an allocation.
	mut added := unsafe { &VgpuMapEntry(C.malloc(table.count * sizeof(VgpuMapEntry))) }
	mut entry := table.first
	for !isnil(entry) {
		added.key = entry.key
		added.value = entry.value
		vgpu_map_link(copy, added)
		added = unsafe { &VgpuMapEntry(voidptr(u64(voidptr(added)) + sizeof(VgpuMapEntry))) }
		entry = entry.next
	}
	if copy.count > vgpu_map_plain_entries {
		vgpu_map_grow(copy, table.used & vgpu_map_text != 0)
	}
	return copy
}

// vgpu_map_snapshot returns a copy for a loop with mutable values that deletes entries of the map.
// The entries of the copy refer to the map in place of the previous entry.
fn vgpu_map_snapshot(table &VgpuMap) &VgpuMap {
	copy := vgpu_map_clone(table)
	mut entry := copy.first
	for !isnil(entry) {
		entry.previous = unsafe { &VgpuMapEntry(voidptr(table)) }
		entry = entry.next
	}
	return copy
}

// vgpu_map_current returns the address of the value in the map of an entry of a snapshot, or
// of the value in the snapshot if the map does not have the key any longer.
fn vgpu_map_current(entry &VgpuMapEntry, _ voidptr, text bool) voidptr {
	found := vgpu_map_find(entry.key, unsafe { &VgpuMap(voidptr(entry.previous)) }, text)
	return voidptr(unsafe { if isnil(found) { &entry.value } else { &found.value } })
}
