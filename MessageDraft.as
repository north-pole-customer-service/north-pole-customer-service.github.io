class MessageDraft {
    private var field:TextField;
    private var onSend:Function;

    public function MessageDraft(field:TextField, sendBtn:MovieClip, onSend:Function) {
        this.field = field;
        this.onSend = onSend;

        // Force dynamic so mobile/Ruffle never opens a soft keyboard
        this.field.type = "dynamic";
        this.field.selectable = false;
        this.field.text = "";

        var draft:MessageDraft = this;
        sendBtn.onRelease = function():Void {
            draft.send();
        };
    }

    public function setText(text:String):Void {
        field.text = (text != undefined) ? text : "";
    }

    public function clear():Void {
        field.text = "";
    }

    public function send():Void {
        var text:String = field.text;
        if (text == "") return;

        clear();
        if (onSend != undefined) {
            onSend(text);
        }
    }
}
