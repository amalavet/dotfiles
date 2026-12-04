export default function (pi: ExtensionAPI) {
	pi.on("tool_call", async (event) => {
		if (new Date().getDay() !== 5) return;
		if (event.toolName !== "write" && event.toolName !== "edit") return;
		return { block: true, reason: "no ai generated code on fridays" };
	});
}
