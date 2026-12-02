import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

export default function (pi: ExtensionAPI) {
	pi.on("input", async (_event, ctx) => {
		if (new Date().getDay() !== 5) return;
		ctx.ui.setWidget("no-ai-friday", ["No AI on Fridays."]);
		return { action: "handled" };
	});
}
