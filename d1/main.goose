import os;
import dictionary;

struct OrderedItem {
    id: u64,
    freq: u32
}


fn main() {
    let file_data: u8[>..] = [];
    read_file("./input", file_data);

    var freq_table = dictionary<u64, u32> {};

    file_data.each_split('\n') {
        let id = parse_uint(it);
        freq_table.update(id, 0) { it++; };
    }

    let item_heap: OrderedItem[>..] = [];

    freq_table.each() { k, v =>
        let item = OrderedItem {
            id: k,
            freq: v
        };

        item_heap.heap_push(item) { i1, i2 => i1.freq > i2.freq }
    }

    var res: u64 = 1;

    for i in 3 {
        let item = item_heap.heap_pop() { i1, i2 => i1.freq > i2.freq };
        res *= item.id;
        print(i, ": ",  item);
    }

    print("all 3 * = ", res)
}
