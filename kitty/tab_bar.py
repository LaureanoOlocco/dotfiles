from kitty.fast_data_types import Screen
from kitty.tab_bar import DrawData, ExtraData, TabBarData, as_rgb


def draw_tab(
    draw_data: DrawData,
    screen: Screen,
    tab: TabBarData,
    before: int,
    max_title_length: int,
    index: int,
    is_last: bool,
    extra_data: ExtraData,
) -> int:
    background = as_rgb(draw_data.default_bg.rgb)
    active_bg = as_rgb(draw_data.active_bg.rgb)
    active_fg = as_rgb(draw_data.active_fg.rgb)
    inactive_fg = as_rgb(draw_data.inactive_fg.rgb)
    inactive_bg = as_rgb(draw_data.inactive_bg.rgb)

    screen.cursor.bg = background
    screen.cursor.bold = screen.cursor.italic = False

    if index == 1:
        screen.draw(" ")

    if tab.is_active:
        screen.cursor.fg = active_bg
        screen.draw("")
        screen.cursor.bg = active_bg
        screen.cursor.fg = active_fg
        screen.draw(f" {index} ")
        screen.cursor.bg = background
        screen.cursor.fg = active_bg
        screen.draw("")
    else:
        screen.cursor.fg = inactive_bg
        screen.draw("")
        screen.cursor.bg = inactive_bg
        screen.cursor.fg = inactive_fg
        screen.draw(f" {index} ")
        screen.cursor.bg = background
        screen.cursor.fg = inactive_bg
        screen.draw("")

    screen.cursor.bg = background
    screen.cursor.fg = inactive_fg
    if not is_last:
        screen.draw(" ")

    return screen.cursor.x
