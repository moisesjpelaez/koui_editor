package arm.editors;

import arm.panels.PropertyFields;
import kha.Font;
import koui.Koui;
import koui.elements.Element;
import koui.elements.Label;
import koui.theme.Style;
import zui.Zui;
import zui.Zui.Handle;

@:access(koui.elements.Element)
class LabelEditor extends ElementEditor {
	var textHandle: Handle = new Handle();

	public function new() {
		super("Label", "Label", "Basic", groups -> new Label("New Label"));
	}

	override public function drawProperties(ui: Zui, elements: Array<Element>): Void {
		ui.text("Label Properties", Center);
		ui.separator();

		PropertyFields.text(ui, textHandle, "Text", elements, e -> (cast e: Label).text, (e, text) -> (cast e: Label).text = text);
	}

	override public function resetSize(element: Element): { width: Int, height: Int } {
		var label: Label = cast element;
		var style: Style = label.style;
		var font: Font = Koui.getFont(style.font.family);
		return {
			width: Std.int(Math.max(1, font.width(style.font.size, label.text))),
			height: style.font.size
		};
	}
}
