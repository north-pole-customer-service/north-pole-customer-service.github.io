class ChatBubble {
    public var bubbleClip:MovieClip;

    private static var nextId:Number = 0;

    private var padding:Number = 10;
    private var minTextWidth:Number = 50;
    private var maxTextWidth:Number = 250;
    private var leftMargin:Number = 20;
    private var rightMargin:Number = 20;

    public function ChatBubble(
        container:MovieClip,
        name:String,
        message:String,
        y:Number,
        containerWidth:Number
    ) {
        nextId++;
        bubbleClip = container.attachMovie(
            "BubbleSymbol",
            "bubble_" + nextId,
            container.getNextHighestDepth()
        );
        format(name, message);
        place(y, containerWidth, name);
    }

    public function getHeight():Number {
        return bubbleClip.textBox._height;
    }

    public function place(y:Number, containerWidth:Number, name:String):Void {
        var isSelf:Boolean = (name.toLowerCase() == "you");
        bubbleClip._x = isSelf ? (containerWidth - bubbleClip.textBox._width - rightMargin) : leftMargin;
        bubbleClip._y = y;
    }

    public static function resetCounter():Void {
        nextId = 0;
    }

    private function format(name:String, message:String):Void {
        var nameText:TextField = bubbleClip.nameText;
        var textField:TextField = bubbleClip.messageText;
        var textBox:MovieClip = bubbleClip.textBox;

        // 1. Configure wrapping & auto-sizing before assigning text
        nameText.multiline = false;
        nameText.wordWrap = false;
        nameText.autoSize = "left";
        nameText.text = name;

        textField.multiline = true;
        textField.wordWrap = false;
        textField.autoSize = "left";
        textField.text = message;

        // 2. Measure message unwrapped first to get its natural width
        var naturalMsgWidth:Number = textField._width;

        // 3. If wider than maxTextWidth, lock to maxTextWidth and wrap
        if (naturalMsgWidth > maxTextWidth) {
            textField.wordWrap = true;
            textField._width = maxTextWidth;
        }

        // 4. Compute actual content box (accounts for short 1-line messages too)
        var contentWidth:Number = Math.max(
            minTextWidth,
            Math.min(maxTextWidth, Math.max(nameText._width, textField._width))
        );

        // 5. Position text fields inside the bubble
        nameText._x = padding;
        nameText._y = padding;

        textField._x = padding;
        textField._y = nameText._y + nameText._height;

        // 6. Resize textBox to wrap both fields
        textBox._width = contentWidth + (padding * 2);
        textBox._height = textField._height + nameText._height + (padding * 2);

        // 7. Tint bubble by sender
        var isSelf:Boolean = (name.toLowerCase() == "you");
        var bubbleColor:Number = isSelf ? 0x0099FF : 0x009900;
        var textColor:Number = isSelf ? 0x92D3FE : 0xFFFF00;

        var boxColor:Color = new Color(textBox);
        boxColor.setRGB(bubbleColor);
        nameText.textColor = textColor;

        // 8. Position the tail and set to matching color for bubble
        if (isSelf) {
            bubbleClip.tail._xscale = -100;
            bubbleClip.tail._x = textBox._width + bubbleClip.tail._width;

            var tailColor:Color = new Color(bubbleClip.tail);
            tailColor.setRGB(bubbleColor);
        } else {
            bubbleClip.tail._x = -bubbleClip.tail._width;
        }
        bubbleClip.tail._y = textBox._height - bubbleClip.tail._height;
    }
}
