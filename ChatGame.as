class ChatGame {
    public var onSay:Function;
    public var onBanner:Function;
    public var onChoices:Function;

    private var episodes:Array;
    private var epIndex:Number = 0;
    private var qIndex:Number = 0;
    private var score:Number = 0;
    private var done:Boolean = false;

    public function ChatGame(episodes:Array) {
        this.episodes = (episodes != undefined) ? episodes : [];
    }

    public function getScore():Number { return score; }
    public function getEpisodeIndex():Number { return epIndex; }
    public function isFinished():Boolean { return done; }

    public function getNpcName():String {
        var ep:Object = currentEpisode();
        return (ep != null && ep.npcName) ? String(ep.npcName) : "ELF333";
    }

    public function startEpisode(index:Number):Void {
        if (index < 0 || index >= episodes.length) {
            done = true;
            wrapChoices([]);
            return;
        }

        epIndex = index;
        qIndex = 0;
        score = 0;
        done = false;

        var ep:Object = episodes[epIndex];
        wrapBanner(ep.npcName + " joined the chat");
        emitBubbles(ep.npcName, ep.intro);
        presentQuestion();
    }

    public function submitAnswer(answer:String):Void {
        var ep:Object = currentEpisode();
        if (done || ep == null || qIndex >= ep.questions.length) return;

        var choice:Object = findChoice(ep.questions[qIndex].choices, answer);
        if (choice == null) return;

        score += (choice.points != undefined) ? Number(choice.points) : 0;
        if (choice.reply) wrapSay(ep.npcName, String(choice.reply), "");

        qIndex++;
        presentQuestion();
    }

    private function presentQuestion():Void {
        var ep:Object = currentEpisode();
        if (ep == null) return;

        if (qIndex >= ep.questions.length) {
            done = true;
            wrapChoices([]);
            emitBubbles(ep.npcName, ep.outro);
            wrapSay(ep.npcName, "Episode " + (epIndex + 1) + " done—your score is " + score + ".", "");
            wrapBanner(ep.npcName + " left the chat");
            return;
        }

        var q:Object = ep.questions[qIndex];
        wrapChoices(choiceLabels(q.choices));
        emitBubbles(ep.npcName, q.bubbles);
    }

    private function emitBubbles(npcName:String, bubbles:Array):Void {
        if (bubbles == undefined) return;
        for (var i:Number = 0; i < bubbles.length; i++) {
            var b:Object = bubbles[i];
            wrapSay(npcName, b.text || "", b.image || "");
        }
    }

    private function choiceLabels(choices:Array):Array {
        var out:Array = [];
        if (choices == undefined) return out;
        for (var i:Number = 0; i < choices.length; i++) {
            out.push(String(choices[i].label));
        }
        return out;
    }

    private function findChoice(choices:Array, label:String):Object {
        if (choices == undefined) return null;
        for (var i:Number = 0; i < choices.length; i++) {
            if (String(choices[i].label) == label) return choices[i];
        }
        return null;
    }

    private function currentEpisode():Object {
        return (epIndex >= 0 && epIndex < episodes.length) ? episodes[epIndex] : null;
    }

    private function wrapSay(name:String, text:String, img:String):Void {
        if (onSay != undefined) onSay(name, text, img);
    }

    private function wrapBanner(text:String):Void {
        if (onBanner != undefined) onBanner(text);
    }

    private function wrapChoices(choices:Array):Void {
        if (onChoices != undefined) onChoices(choices);
    }
}
