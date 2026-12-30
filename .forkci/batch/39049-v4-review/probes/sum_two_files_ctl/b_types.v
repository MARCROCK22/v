module main

struct Thing {
	name string
}

type Item = Thing | []Item | string
