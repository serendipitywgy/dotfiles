from kittens.tui.handler import result_handler
from kitty.fast_data_types import get_options


PRESETS = (
    (),
    ("cursor-trail-motion-blur",),
    ("cursor-trail-blaze",),
    ("cursor-trail-lightning",),
    ("cursor-trail-railgun",),
    ("cursor-trail-torpedo",),
    ("cursor-trail-pixiedust",),
)


def main(args):
    raise SystemExit("Use the Ctrl+Shift+F9 kitty shortcut to cycle cursor trails.")


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    opts = get_options()
    current = opts.custom_shaders
    next_index = PRESETS.index(current) + 1 if current in PRESETS else 0
    shaders = PRESETS[next_index % len(PRESETS)]
    overrides = tuple(
        line for line in opts.config_overrides if not line.startswith("custom_shaders ")
    )
    if shaders:
        overrides += (f"custom_shaders {shaders[0]}",)
    boss.load_config_file(apply_overrides=False, overrides=overrides)
