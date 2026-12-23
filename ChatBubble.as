class ChatBubble {
    public var bubbleClip:MovieClip;

    private static var nextId:Number = 0;
    private static var activeSound:Sound = null;

    private var padding:Number = 10;
    private var gap:Number = 8;
    private var maxImageWidth:Number = 240;
    private var maxImageHeight:Number = 180;
    private var minTextWidth:Number = 50;
    private var maxTextWidth:Number = 250;
    private var leftMargin:Number = 20;
    private var rightMargin:Number = 20;
    private var soundGap:Number = 6;

    public function ChatBubble(
        container:MovieClip,
        name:String,
        message:String,
        y:Number,
        containerWidth:Number,
        imageSymbolId:String,
        soundId:String
    ) {
        nextId++;
        bubbleClip = container.attachMovie(
            "BubbleSymbol",
            "bubble_" + nextId,
            container.getNextHighestDepth()
        );
        layout(name, message, imageSymbolId, soundId);
        place(y, containerWidth, name);
    }

    public function getHeight():Number {
        return bubbleClip.textBox._height;
    }

    public function place(y:Number, containerWidth:Number, name:String):Void {
        var isSelf:Boolean = (name.toLowerCase() == "you");
        var totalWidth:Number = bubbleClip.textBox._width +
            ((bubbleClip.speakerBtn != undefined) ? (soundGap + bubbleClip.speakerBtn._width) : 0);

        bubbleClip._x = isSelf ? (containerWidth - totalWidth - rightMargin) : leftMargin;
        bubbleClip._y = y;
    }

    public static function resetCounter():Void {
        nextId = 0;
    }

    private function layout(name:String, message:String, imageSymbolId:String, soundId:String):Void {
        var nameText:TextField = bubbleClip.nameText;
        var messageText:TextField = bubbleClip.messageText;
        var textBox:MovieClip = bubbleClip.textBox;
        var isSelf:Boolean = (name.toLowerCase() == "you");
        var isSanta:Boolean = (name.toLowerCase() == "santa");

        // 1. Sender label
        nameText.multiline = false;
        nameText.wordWrap = false;
        nameText.autoSize = "left";
        nameText.text = name;

        // 2. Optional photo
        var photo:MovieClip = null;
        if (imageSymbolId != undefined && imageSymbolId != null && imageSymbolId != "") {
            photo = bubbleClip.attachMovie(imageSymbolId, "photo", bubbleClip.getNextHighestDepth());
            if (photo != undefined) {
                var scale:Number = Math.min(
                    1,
                    Math.min(maxImageWidth / photo._width, maxImageHeight / photo._height)
                ) * 100;
                photo._xscale = scale;
                photo._yscale = scale;
            }
        }

        // 3. Message text (wrap if wider than maxTextWidth)
        var hasMessage:Boolean = (message != undefined && message != null && message != "");
        messageText.multiline = true;
        messageText.wordWrap = false;
        messageText.autoSize = "left";
        messageText.text = hasMessage ? message : "";

        if (hasMessage && messageText._width > maxTextWidth) {
            messageText.wordWrap = true;
            messageText._width = maxTextWidth;
        }

        // 4. Compute bubble size from widest element
        var photoWidth:Number = (photo != undefined) ? photo._width : 0;
        var msgWidth:Number = hasMessage ? messageText._width : 0;
        var innerWidth:Number = Math.max(minTextWidth, Math.max(nameText._width, Math.max(msgWidth, photoWidth)));

        // 5. Stack rows vertically using nextY
        var nextY:Number = padding;

        nameText._x = padding;
        nameText._y = nextY;
        nextY += nameText._height;

        if (photo != undefined) {
            nextY += gap;
            photo._x = padding;
            photo._y = nextY;
            nextY += photo._height;
        }

        if (hasMessage) {
            nextY += gap;
            messageText._x = padding;
            messageText._y = nextY;
            nextY += messageText._height;
        }

        textBox._width = innerWidth + (padding * 2);
        textBox._height = nextY + padding;

        // 6. Colors & tail
        var bubbleColor:Number = isSelf ? 0x0099FF : (isSanta ? 0x990000 : 0x009900);
        var nameColor:Number = isSelf ? 0x92D3FE : 0xFFFF00;

        new Color(textBox).setRGB(bubbleColor);
        new Color(bubbleClip.tail).setRGB(bubbleColor);
        nameText.textColor = nameColor;

        if (isSelf) {
            bubbleClip.tail._xscale = -100;
            bubbleClip.tail._x = textBox._width + bubbleClip.tail._width;
        } else {
            bubbleClip.tail._x = -bubbleClip.tail._width;
        }
        bubbleClip.tail._y = textBox._height - bubbleClip.tail._height;

        // 7. Optional clickable speaker icon
        if (soundId != undefined && soundId != null && soundId != "") {
            var speaker:MovieClip = bubbleClip.attachMovie(
                "SpeakerIconSymbol",
                "speakerBtn",
                bubbleClip.getNextHighestDepth()
            );
            if (speaker != undefined) {
                speaker._y = Math.round((textBox._height - speaker._height) * 0.5);
                speaker._x = isSelf ? (-speaker._width - soundGap) : (textBox._width + soundGap);
                speaker.onRelease = function():Void {
                    ChatBubble.playSound(soundId);
                };
            }
        }
    }

    private static function playSound(soundId:String):Void {
        if (activeSound != null) {
            activeSound.stop();
        }
        var s:Sound = new Sound();
        s.attachSound(soundId);
        s.start(0, 1);
        activeSound = s;
    }
}
