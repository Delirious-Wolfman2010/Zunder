const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{
        .default_target = .{
            .os_tag = .macos,
            .os_version_min = .{ .semver = .{ .major = 15, .minor = 0, .patch = 0 } },
        },
    });
    const optimize = b.standardOptimizeOption(.{});

    const obj = b.addObject(.{
        .name = "zunder",
        .use_llvm = true,
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    const link = if (target.result.os.tag == .macos)
        b.addSystemCommand(&.{ b.graph.zig_exe, "cc", "-mmacosx-version-min=15.0", "-o" })
    else
        b.addSystemCommand(&.{ b.graph.zig_exe, "cc", "-o" });
    const exe_name = if (target.result.os.tag == .windows) "zunder.exe" else "zunder";
    const out_exe = link.addOutputFileArg(exe_name);
    link.addFileArg(obj.getEmittedBin());

    const install = b.addInstallBinFile(out_exe, exe_name);
    b.getInstallStep().dependOn(&install.step);
}
