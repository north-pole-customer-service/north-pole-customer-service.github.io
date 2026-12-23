class MessageQueue {
    private var queue:Array = [];
    private var timerId:Number = 0;
    private var delayMs:Number;
    private var onNext:Function;
    private var onEmpty:Function;

    public function MessageQueue(onNext:Function, delayMs:Number, onEmpty:Function) {
        this.onNext = onNext;
        this.delayMs = (delayMs != undefined) ? delayMs : 450;
        this.onEmpty = onEmpty;
    }

    public function enqueue(name:String, message:String, imageSymbolId:String, soundId:String):Void {
        var safeImageId:String = (imageSymbolId != undefined) ? imageSymbolId : "";
        var safeSoundId:String = (soundId != undefined) ? soundId : "";
        queue.push({ name: name, message: message, imageSymbolId: safeImageId, soundId: safeSoundId });

        if (timerId == 0) {
            processNext();
            timerId = setInterval(this, "processNext", delayMs);
        }
    }

    public function isBusy():Boolean {
        return (queue.length > 0) || (timerId != 0);
    }

    public function peekSender():String {
        return (queue.length > 0) ? String(queue[0].name) : "";
    }

    public function getLength():Number {
        return queue.length;
    }

    public function clear():Void {
        queue = [];
        if (timerId != 0) {
            clearInterval(timerId);
            timerId = 0;
        }
    }

    private function processNext():Void {
        if (queue.length == 0) {
            clear();
            if (onEmpty != undefined) {
                onEmpty();
            }
            return;
        }

        var item:Object = queue.shift();
        onNext(item.name, item.message, item.imageSymbolId, item.soundId);
    }
}
