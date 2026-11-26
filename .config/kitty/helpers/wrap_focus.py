from kittens.tui.handler import result_handler


def main(args):
    pass


def wrapped_group(active, groups, direction):
    origin = active.geometry
    candidates = []
    for group in groups:
        box = group.geometry
        if direction in ("left", "right"):
            overlap = min(origin.bottom, box.bottom) - max(origin.top, box.top)
            edge = box.left if direction == "right" else -box.right
        else:
            overlap = min(origin.right, box.right) - max(origin.left, box.left)
            edge = box.top if direction == "down" else -box.bottom
        if overlap <= 0 or group.id == active.id:
            continue
        candidates.append((edge, -overlap, group.id))
    return min(candidates)[2] if candidates else None


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    tab = boss.active_tab
    direction = args[1]
    neighbor = tab.neighboring_group_id(direction)
    if neighbor is None:
        windows = tab.windows
        neighbor = wrapped_group(windows.active_group, windows.iter_visible_groups(), direction)
    if neighbor is not None:
        tab.windows.set_active_group(neighbor)
