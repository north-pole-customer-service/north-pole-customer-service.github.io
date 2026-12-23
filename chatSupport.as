// ==========================================
// Chat & Mask Configuration
// ==========================================
var nextBubbleY:Number = 12;               // Relative Y inside chatContainer (top padding)
var bubbleSpacing:Number = 12;            // Vertical gap between bubbles/banners
var chatContainerMaxY:Number = 50;        // Cannot scroll container down past y = 50

var viewWidth:Number = Stage.width;       // Or replace with your fixed chat width if narrower
var viewHeight:Number = 350;              // Visible height of chatMask
var autoFollowLatest:Boolean = true;      // Snap to bottom when a new message arrives

// Drag state
var isDragging:Boolean = false;
var dragStartY:Number = 0;
var containerStartY:Number = 0;

// Queue, typing indicator & game state
var typingBubble:TypingBubble = new TypingBubble(chatContainer, "TypingBubbleSymbol");
var chatQueue:MessageQueue = new MessageQueue(spawnChatMessage, 1500, refreshChatUI);
var chatGame:ChatGame = new ChatGame(EpisodeData.getAll());
var pendingChoices:Array = [];

// Draft staging & pre-written choice menu
var messageDraft:MessageDraft = new MessageDraft(
    inputField,
    sendButton,
    function(message:String):Void {
        if (chatQueue.isBusy()) {
            return;
        }
        addChatMessage("YOU", message, "", "");
        chatGame.submitAnswer(message);
    }
);

var choiceMenu:ChoiceMenu = new ChoiceMenu(
    _root, // Or a dedicated UI layer above chatContainer/chatMask
    "ChoiceItemSymbol",
    function(selectedMessage:String):Void {
        if (chatQueue.isBusy() || chatGame.isFinished()) {
            return;
        }
        messageDraft.setText(selectedMessage);
        choiceMenu.close();
    }
);

// Apply mask to the chat message container
chatContainer.setMask(chatMask);

// ==========================================
// 1. Spawn, Stack & Auto-Scroll
// ==========================================
function spawnChatMessage(name:String, message:String, imageSymbolId:String, soundId:String):Void {
    if (name != undefined && name.toLowerCase() == "system") {
        var banner:SystemBanner = new SystemBanner(chatContainer, message, nextBubbleY, viewWidth);
        nextBubbleY += banner.getHeight() + bubbleSpacing;
        refreshChatUI();
        return;
    }

    var bubble:ChatBubble = new ChatBubble(
        chatContainer,
        name,
        message,
        nextBubbleY,
        viewWidth,
        imageSymbolId,
        soundId
    );

    nextBubbleY += bubble.getHeight() + bubbleSpacing;
    refreshChatUI();
}

function setInputLocked(locked:Boolean):Void {
    var enabled:Boolean = (!locked) && (!chatGame.isFinished());
    var canPickChoice:Boolean = enabled && (pendingChoices.length > 0);

    if (inputField != undefined) {
        inputField._alpha = enabled ? 100 : 40;
    }

    if (sendButton != undefined) {
        sendButton.enabled = enabled;
        sendButton._alpha = enabled ? 100 : 40;
    }

    if (replyButton != undefined) {
        replyButton.enabled = canPickChoice;
        replyButton._alpha = canPickChoice ? 100 : 40;
    }

    if (!canPickChoice && choiceMenu.isOpen()) {
        choiceMenu.close();
    }
}

function refreshChatUI():Void {
    var isBusy:Boolean = chatQueue.isBusy();
    var nextSender:String = chatQueue.peekSender().toLowerCase();
    var showTyping:Boolean = (nextSender != "") && (nextSender != "you") && (nextSender != "system");

    if (showTyping) {
        typingBubble.show(20, nextBubbleY);
    } else {
        typingBubble.hide();
    }

    setInputLocked(isBusy);

    if (autoFollowLatest) {
        scrollToBottom();
    } else {
        clampScroll();
    }
}

// ==========================================
// 2. Scroll Bounds & Helpers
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
// 3. Touch, Drag Scrolling & Reply Controls
// ==========================================
touchDrag.onPress = function():Void {
    isDragging = true;
    dragStartY = _root._ymouse;
    containerStartY = chatContainer._y;
    //autoFollowLatest = false; // Pause auto-snap while user manually scrolls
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

replyButton.onPress = function():Void {
    if (chatQueue.isBusy() || chatGame.isFinished() || pendingChoices.length == 0) {
        return;
    }

    if (choiceMenu.isOpen()) {
        choiceMenu.close();
        return;
    }
    choiceMenu.open(pendingChoices, 20, replyButton._y - 10);
};

// ==========================================
// 4. Game Wiring & Start
// ==========================================
function addChatMessage(name:String, message:String, imageSymbolId:String, soundId:String):Void {
    chatQueue.enqueue(name, message, imageSymbolId, soundId);
    refreshChatUI();
}

function addSystemMessage(message:String):Void {
    addChatMessage("SYSTEM", message, "", "");
}

chatGame.onSay = function(name:String, msg:String, img:String, soundId:String):Void {
    addChatMessage(name, msg, img, soundId);
};

chatGame.onBanner = function(msg:String):Void {
    addSystemMessage(msg);
};

chatGame.onChoices = function(choices:Array):Void {
    pendingChoices = choices;
    refreshChatUI();
};

chatGame.startEpisode(curr_episode);
