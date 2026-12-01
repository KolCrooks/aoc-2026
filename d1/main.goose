import os;
import dictionary;
import std;

struct OrderedItem {
    id: u64,
    freq: u32
}


fn main() {
    let file_data: u8[>..] = [];
    read_file("./input", file_data);

    var freq_table = dictionary<u64, u32> {};

    file_data.each_split('\n') {
        if it.len > 0 {
            let id = parse_uint(it);
            freq_table.update(id, 0) { it++; };
        }
    }

    let item_max_heap: OrderedItem[>..] = [];
    let item_min_heap: OrderedItem[>..] = [];

    freq_table.each() { k, v =>
        let item = OrderedItem {
            id: k,
            freq: v
        };

        item_max_heap.heap_push(item) { i1, i2 => i1.freq > i2.freq }
        item_min_heap.heap_push(item) { i1, i2 => i1.freq < i2.freq }
    }

    var max_res: u64 = 1;
    var min_res: u64 = 1;

    for i in 3 {
        let max_item = item_max_heap.heap_pop() { i1, i2 => i1.freq > i2.freq };
        let min_item = item_min_heap.heap_pop() { i1, i2 => i1.freq < i2.freq };
        max_res *= max_item.id;
        min_res *= min_item.id;
        print(i, ": ",  max_item, " ", min_item);
    }

    print("max all 3 * = ", max_res);
    print("min all 3 * = ", min_res);
}
