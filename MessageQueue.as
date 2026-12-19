class MessageQueue {
    private var queue:Array = [];
    private var timerId:Number = 0;
    private var delayMs:Number;
    private var onNext:Function;

    public function MessageQueue(onNext:Function, delayMs:Number) {
        this.onNext = onNext;
        this.delayMs = delayMs;
    }

    public function enqueue(name:String, message:String):Void {
        queue.push({ name: name, message: message });

        if (timerId == 0) {
            processNext(); // Show the first message right away
            timerId = setInterval(this, "processNext", delayMs);
        }
    }

    private function processNext():Void {
        if (queue.length == 0) {
            clear();
            return;
        }

        var item:Object = queue.shift();
        onNext(item.name, item.message);
    }

    public function clear():Void {
        queue = [];
        clearInterval(timerId);
        timerId = 0;
    }
}
