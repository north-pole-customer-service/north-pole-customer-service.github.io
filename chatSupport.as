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

// Apply mask to the chat message container
chatContainer.setMask(chatMask);

// ==========================================
// 1. Spawn, Stack & Auto-Scroll
// ==========================================
function addChatMessage(name:String, message:String):Void {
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
    var maxTextWidth:Number = 250;

    // 1. Wrap text at a fixed width
    nameText.text = name;
    textField.multiline = true;
    textField.wordWrap = true;
    textField._width = maxTextWidth;
    textField.autoSize = "left";
    textField.text = message;

    // 2. Position text and resize textBox to fit
    nameText._x = padding;
    nameText._y = padding;
    textField._x = padding;
    textField._y = padding + nameText._height;
    textBox._width = Math.min(maxTextWidth, textField._width) + (padding * 2);
    textBox._height = textField._height + nameText._height + (padding * 2);

    
    // 4. Tint bubble by sender
    var isSelf:Boolean = (name.toLowerCase() == "you");
    var bubbleColor:Number = isSelf ? 0x0099FF : 0x009900;
    var textColor:Number = isSelf ? 0x92D3FE : 0xFFFF00;

    var boxColor:Color = new Color(textBox);
    boxColor.setRGB(bubbleColor);
    nameText.textColor = textColor;

    // 3. Position the tail and set to matching color for bubble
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
    var contentHeight:Number = Math.max(0, nextBubbleY - bubbleSpacing);
    var minY:Number = Math.min(maxY, maxY + viewHeight - contentHeight);

    if (chatContainer._y < minY) chatContainer._y = minY;
    if (chatContainer._y > maxY) chatContainer._y = maxY;

    updateScrollbar(minY, maxY, contentHeight);
}

function scrollToBottom():Void {
    var maxY:Number = chatContainerMaxY;
    var contentHeight:Number = Math.max(0, nextBubbleY - bubbleSpacing);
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
addChatMessage("ELF333", "Hey! How's it going?");
addChatMessage("ELF333", "1Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "2Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "3Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "4Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "5Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("ELF333", "6Just testing out the dynamic chat bubbles in AS2.");
addChatMessage("YOU", "hi");
