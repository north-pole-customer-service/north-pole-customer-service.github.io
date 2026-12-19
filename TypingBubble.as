class TypingBubble {
    private var container:MovieClip;
    private var symbolId:String;
    private var clip:MovieClip = null;

    public function TypingBubble(container:MovieClip, symbolId:String) {
        this.container = container;
        this.symbolId = (symbolId != undefined) ? symbolId : "TypingBubbleSymbol";
    }

    public function show(x:Number, y:Number):Void {
        if (clip == null) {
            clip = container.attachMovie(symbolId, "typing_bubble", container.getNextHighestDepth());
        }
        clip._x = x;
        clip._y = y;
    }

    public function hide():Void {
        if (clip == null) return;
        clip.removeMovieClip();
        clip = null;
    }

    public function getHeight():Number {
        return (clip != null) ? clip._height : 0;
    }
}
