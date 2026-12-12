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
        b.addSystemCommand(&.{ "cc", "-mmacosx-version-min=15.0", "-o" })
    else
        b.addSystemCommand(&.{ "cc", "-o" });
    const out_exe = link.addOutputFileArg("zunder");
    link.addFileArg(obj.getEmittedBin());

    const install = b.addInstallBinFile(out_exe, "zunder");
    b.getInstallStep().dependOn(&install.step);
}
