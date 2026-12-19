// ==========================================
// Chat & Mask Configuration
// ==========================================
var nextBubbleY:Number = 12;               // Relative Y inside chatContainer (top padding)
var bubbleSpacing:Number = 12;            // Vertical gap between bubbles
var bubbleCount:Number = 0;               // Unique depth & instance counter
var chatContainerMaxY:Number = 50;        // Cannot scroll container down past y = 50

var viewHeight:Number = 350;              // Visible height of chatMask
var autoFollowLatest:Boolean = true;      // Snap to bottom when a new message arrives

// Drag state
var isDragging:Boolean = false;
var dragStartY:Number = 0;
var containerStartY:Number = 0;

// Queue & typing indicator
var typingBubble:TypingBubble = new TypingBubble(chatContainer, "TypingBubbleSymbol");
var chatQueue:MessageQueue = new MessageQueue(spawnChatMessage, 1000, refreshChatUI);

// Apply mask to the chat message container
chatContainer.setMask(chatMask);

// ==========================================
// 1. Spawn, Stack & Auto-Scroll
// ==========================================
function spawnChatMessage(name:String, message:String):Void {
    bubbleCount++;
    var instanceName:String = "bubble_" + bubbleCount;
    var depth:Number = chatContainer.getNextHighestDepth();

    // Create a new bubble from the Library
    var newBubble:MovieClip = chatContainer.attachMovie("BubbleSymbol", instanceName, depth);

    // Format text and resize the bubble
    setBubbleText(newBubble, name, message);

    // Position the bubble and update the Y tracker for the next message
    var isSelf:Boolean = (name.toLowerCase() == "you");
    if (isSelf) {
        newBubble._x = chatContainer._width - (newBubble._width);
    } else {
        newBubble._x = 20;
    }
    newBubble._y = nextBubbleY;
    nextBubbleY += newBubble.textBox._height + bubbleSpacing;

    refreshChatUI();
}

function refreshChatUI():Void {
    var nextSender:String = chatQueue.peekSender();
    var showTyping:Boolean = (nextSender != "") && (nextSender.toLowerCase() != "you");

    if (showTyping) {
        typingBubble.show(20, nextBubbleY);
    } else {
        typingBubble.hide();
    }

    if (autoFollowLatest) {
        scrollToBottom();
    } else {
        clampScroll();
    }
}

// ==========================================
// 2. Resize & Format a Bubble
// ==========================================
function setBubbleText(bubble:MovieClip, name:String, message:String):Void {
    var nameText:TextField = bubble.nameText;
    var textField:TextField = bubble.messageText;
    var textBox:MovieClip = bubble.textBox;
    var padding:Number = 10;
    var minTextWidth:Number = 50;
    var maxTextWidth:Number = 250;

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
    var contentWidth:Number = Math.max(minTextWidth,
            Math.min(maxTextWidth,
                Math.max(nameText._width, textField._width)
            )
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
        bubble.tail._xscale = -100;
        bubble.tail._x = textBox._width + bubble.tail._width;

        var tailColor:Color = new Color(bubble.tail);
        tailColor.setRGB(bubbleColor);
    } else {
        bubble.tail._x = -bubble.tail._width;
    }
    bubble.tail._y = textBox._height - bubble.tail._height;
}

// ==========================================
// 3. Scroll Bounds & Helpers
// ==========================================
function getContentHeight():Number {
    var base:Number = Math.max(0, nextBubbleY - bubbleSpacing);
    var typingBubbleHeight:Number = typingBubble.getHeight();
    return (typingBubbleHeight > 0) ? (base + typingBubbleHeight + bubbleSpacing) : base;
}

function updateScrollbar(minY:Number, maxY:Number, contentHeight:Number):Void {
    if (scrollThumb == undefined || scrollTrack == undefined) {
        return;
    }

    var minThumbHeight:Number = 24;
    var ratio:Number = (contentHeight > 0) ? Math.min(1, viewHeight / contentHeight) : 1;
    scrollThumb._height = Math.max(minThumbHeight, Math.min(scrollTrack._height, scrollTrack._height * ratio));

    var range:Number = maxY - minY;
    var progress:Number = (range == 0) ? 0 : (maxY - chatContainer._y) / range;
    var travel:Number = Math.max(0, scrollTrack._height - scrollThumb._height);
    scrollThumb._y = scrollTrack._y + (progress * travel);
}

function clampScroll():Void {
    var maxY:Number = chatContainerMaxY;
    var contentHeight:Number = getContentHeight();
    var minY:Number = Math.min(maxY, maxY + viewHeight - contentHeight);

    if (chatContainer._y < minY) chatContainer._y = minY;
    if (chatContainer._y > maxY) chatContainer._y = maxY;

    updateScrollbar(minY, maxY, contentHeight);
}

function scrollToBottom():Void {
    var maxY:Number = chatContainerMaxY;
    var contentHeight:Number = getContentHeight();
    chatContainer._y = Math.min(maxY, maxY + viewHeight - contentHeight);
    clampScroll();
}

// ==========================================
// 4. Touch & Drag Scrolling
// ==========================================
touchDrag.onPress = function():Void {
    isDragging = true;
    dragStartY = _root._ymouse;
    containerStartY = chatContainer._y;
    autoFollowLatest = false; // Pause auto-snap while user manually scrolls
};

function stopChatDrag():Void {
    if (!isDragging) return;
    isDragging = false;
    clampScroll();
}

touchDrag.onRelease = stopChatDrag;
touchDrag.onReleaseOutside = stopChatDrag;

this.onMouseMove = function():Void {
    if (!isDragging) return;
    var deltaY:Number = _root._ymouse - dragStartY;
    chatContainer._y = containerStartY + deltaY;
    clampScroll();
    updateAfterEvent();
};

// ==========================================
// 5. Usage
// ==========================================
function addChatMessage(name:String, message:String):Void {
    chatQueue.enqueue(name, message);
    refreshChatUI();
}

addChatMessage("ELF333", "Hey! How's it going?");
addChatMessage("ELF333", "1Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "2Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "3Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "4Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "5Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "6Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("YOU", "hi");
