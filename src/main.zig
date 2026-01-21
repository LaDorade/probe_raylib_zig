const std = @import("std");
const rl = @cImport({
    @cInclude("raylib.h");
    @cInclude("raygui.h");
});

pub fn main() !void {
    rl.InitWindow(800, 600, "game");
    defer rl.CloseWindow();
    rl.SetTargetFPS(60);

    while (!rl.WindowShouldClose()) {
        rl.BeginDrawing();
        defer rl.EndDrawing();

        rl.ClearBackground(rl.RAYWHITE);

        _ = rl.GuiMessageBox(
            .{ .x = 85, .y = 70, .width = 250, .height = 100 },
            "#191#Message Box",
            "Hi! This is a message!",
            "Nice;Cool",
        );

        for (0..3) |i| {
            const mult: c_int = @intCast(i);
            const amp = 25;
            const frq = 10;
            const delay = 500;
            const offset = 200;
            rl.DrawRectangle(
                100 * (mult + 1),
                @intFromFloat(offset + amp * @sin(frq * rl.GetTime() + @as(f32, @floatFromInt(delay * (mult + 1))))),
                20,
                20,
                rl.BLACK,
            );
        }
    }
}
