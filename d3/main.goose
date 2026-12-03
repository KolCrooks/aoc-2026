import os;

fn kernel(n: i64, row_width: i64) -> i64[4] {
    [0, n, n*row_width, n*(row_width+1)]
}

const test = """
#######
#######
#######
#######
#######
#######
#######
""";

fn main() {
    // let raw_grid = test;
    let raw_grid: u8[>..] = [];
    read_file("./input", raw_grid);

    let width = split_once(raw_grid, '\n').len;

    let bitgrid: bool[..] = [..width*width];
    bitgrid.resize(width*width, false);

    var i = 0;
    each_split(raw_grid, '\n') {
        bitgrid[i*width..(i+1)*width]
            .move_from(map(it) { it == '#' }[..width]);
        i++;
    }

    part1(bitgrid, width);
    part2(bitgrid, width);
}

fn part1(grid: bool[:], width: i64) {
    var squares = 0;
    for idx in width*width {
        let biggest_square = width - max(idx % width, idx / width) - 1;
        guard biggest_square > 0 else { continue; }

        for size in biggest_square {
            let is_square = all(kernel(size+1, width)) { grid[idx + it] };
            if is_square {
                squares += 1;
            };
        }
    }

    print("squares: ", squares);
}

fn kernels(n: i64, row_width: i64) -> i64[4][] {
    let ks: i64[4][>..] = [];
    for i in n {
        ks.push([i, n+row_width*i, (n-i)*row_width, n*(row_width+1)-i]);
    }
    ks
}

fn draw_grid(grid: bool[:], width: i64) {
    each_chunk(grid, width) { chunk, _ =>
        print(chunk.map() {
            if it { '#' as u8 } else { '.' }
        });
    }
}

fn blank_grid(width: i64) -> bool[..] {
    let bitgrid: bool[..] = [..width*width];
    bitgrid.resize(width*width, false);
    return bitgrid;
}

fn part2(grid: bool[:], width: i64) {
    var squares = 0;
    for idx in width*width {
        let biggest_square = width - max(idx % width, idx / width) - 1;
        guard biggest_square > 0 else { continue; }

        for size in biggest_square {
            for kernel in kernels(size+1, width) {
            let is_square = all(kernel) { grid[idx + it] };
                if is_square {
                    squares += 1;
                };
            }
        }
    }

    print("squares: ", squares);
}
