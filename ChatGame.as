class ChatGame {
    public var onSay:Function;
    public var onBanner:Function;
    public var onChoices:Function;

    private var episodes:Array;
    private var epIndex:Number = 0;
    private var qIndex:Number = 0;
    private var score:Number = 0;
    private var missedCurrent:Boolean = false;
    private var done:Boolean = false;

    public function ChatGame(episodes:Array) {
        this.episodes = (episodes != undefined) ? episodes : [];
    }

    public function getScore():Number { return score; }
    public function getEpisodeIndex():Number { return epIndex; }
    public function isFinished():Boolean { return done; }

    public function getNpcName():String {
        var ep:Object = currentEpisode();
        return (ep != null && ep.npcName) ? ep.npcName : "ELF333";
    }

    public function startEpisode(index:Number):Void {
        if (index < 0 || index >= episodes.length) {
            done = true;
            wrapChoices([]);
            return;
        }

        epIndex = index;
        qIndex = 0;
        missedCurrent = false;
        done = false;

        var ep:Object = episodes[epIndex];
        wrapBanner(ep.npcName + " joined the chat");
        if (ep.intro) wrapSay(ep.npcName, ep.intro, "");
        askQuestion();
    }

    public function submitAnswer(answer:String):Void {
        var ep:Object = currentEpisode();
        if (done || ep == null || qIndex >= ep.questions.length) return;

        var q:Object = ep.questions[qIndex];
        if (answer == q.correct) {
            if (!missedCurrent) {
                score += (q.points != undefined) ? Number(q.points) : 1;
            }
            qIndex++;
            missedCurrent = false;
            wrapSay(ep.npcName, "Spot on!", "");
            askQuestion();
        } else {
            missedCurrent = true;
            wrapSay(ep.npcName, q.retryHint || "Not quite—try again.", "");
        }
    }

    private function askQuestion():Void {
        var ep:Object = currentEpisode();
        if (ep == null) return;

        if (qIndex >= ep.questions.length) {
            done = true;
            wrapChoices([]);
            wrapSay(ep.npcName, ep.outro || "Nice work—that wraps up this part.", "");
            wrapSay(ep.npcName, "Episode " + (epIndex + 1) + " done—your score is " + score + ".", "");
            wrapBanner(ep.npcName + " left the chat");
            return;
        }

        var q:Object = ep.questions[qIndex];
        wrapChoices(q.choices);
        wrapSay(ep.npcName, q.prompt, q.image || "");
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
