class ChatGame {
    public var onSay:Function;
    public var onBanner:Function;
    public var onChoices:Function;

    private var episodes:Array;
    private var epIndex:Number = 0;
    private var qIndex:Number = 0;
    private var lives:Number = 3;
    private var done:Boolean = false;

    public function ChatGame(episodes:Array) {
        this.episodes = (episodes != undefined) ? episodes : [];
    }

    public function getLives():Number { return lives; }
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
        lives = 3;
        done = false;

        if (_root.saveData.data.qIndex != undefined) {
            qIndex = _root.saveData.data.qIndex;
        }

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

        var dmg:Number = (choice.damage != undefined) ? Number(choice.damage) : 0;
        lives -= dmg;

        emitBubbles(ep.npcName, choice.reply);

        if (lives <= 0) {
            finishEpisode(ep, false);
            return;
        }

        qIndex++;
        presentQuestion();
    }

    private function presentQuestion():Void {
        var ep:Object = currentEpisode();
        if (ep == null) return;

        if (qIndex >= ep.questions.length) {
            finishEpisode(ep, true);
            return;
        }

        var q:Object = ep.questions[qIndex];
        wrapChoices(choiceLabels(q.choices));
        emitBubbles(ep.npcName, q.bubbles);
    }

    private function finishEpisode(ep:Object, cleared:Boolean):Void {
        wrapChoices([]);

        if (cleared) {
            _root.saveData.data.qIndex = 0; // reset question to begining for episode
            _root.saveData.flush();
            emitBubbles(ep.npcName, ep.outro);
            wrapBanner(ep.npcName + " left the chat");
            wrapBanner("Mission success");
        } else {
            _root.saveData.data.qIndex = qIndex;
            _root.saveData.flush();
            wrapBanner(ep.npcName + " left the chat");
            wrapBanner("Mission Failed. Please contact customer support again.");
        }
        done = true;
    }

    private function emitBubbles(npcName:String, bubbles:Array):Void {
        if (bubbles == undefined) return;
        for (var i:Number = 0; i < bubbles.length; i++) {
            var b:Object = bubbles[i];
            wrapSay(npcName, b.text || "", b.image || "", b.sound || "");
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

    private function wrapSay(name:String, text:String, img:String, soundId:String):Void {
        if (onSay != undefined) onSay(name, text, img, soundId);
    }

    private function wrapBanner(text:String):Void {
        if (onBanner != undefined) onBanner(text);
    }

    private function wrapChoices(choices:Array):Void {
        if (onChoices != undefined) onChoices(choices);
    }
}
