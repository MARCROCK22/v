module main

import cache

fn use() string {
	return '${cache.clear('text')} ${cache.len()} ${cache.limit}'
}
