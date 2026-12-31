const std = @import("std");
const zine = @import("zine");

pub fn build(b: *std.Build) void {
    const drafts = b.option(bool, "drafts", "Include draft posts") orelse false;

    const website = zine.website(b, .{ .force = true });
    if (drafts) website.addArg("--drafts");
    b.getInstallStep().dependOn(&website.step);

    const serve = zine.serve(b, .{});
    if (drafts) serve.addArg("--drafts");
    b.step("serve", "Serve the site locally with live reload").dependOn(&serve.step);
}
