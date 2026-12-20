class ChoiceMenu {
    private var container:MovieClip;
    private var symbolId:String;
    private var onSelect:Function;
    private var menuClip:MovieClip = null;

    private var itemSpacing:Number = 8;
    private var bgPaddingX:Number = 16;
    private var bgPaddingY:Number = 16;
    private var minBgWidth:Number = 120;
    private var maxTextWidth:Number = 260;

    public function ChoiceMenu(container:MovieClip, symbolId:String, onSelect:Function) {
        this.container = container;
        this.symbolId = (symbolId != undefined) ? symbolId : "ChoiceItemSymbol";
        this.onSelect = onSelect;
    }

    public function isOpen():Boolean {
        return (menuClip != null);
    }

    public function open(choices:Array, x:Number, bottomY:Number):Void {
        close();
        if (choices == null || choices.length == 0) return;

        menuClip = container.createEmptyMovieClip("choice_menu", container.getNextHighestDepth());

        var nextY:Number = 0;
        var i:Number = 0;
        for (i = 0; i < choices.length; i++) {
            var item:MovieClip = createChoiceItem(String(choices[i]), i, nextY);
            nextY += item._height + itemSpacing;
        }

        var totalHeight:Number = nextY - itemSpacing;
        menuClip._x = x;
        menuClip._y = bottomY - totalHeight;
    }

    public function close():Void {
        if (menuClip == null) return;
        menuClip.removeMovieClip();
        menuClip = null;
    }

    private function createChoiceItem(label:String, index:Number, y:Number):MovieClip {
        var item:MovieClip = menuClip.attachMovie(
            symbolId,
            "choice_" + index,
            menuClip.getNextHighestDepth()
        );

        var labelText:TextField = item.labelText;

        // Measure unwrapped first so short choices stay compact
        labelText.multiline = true;
        labelText.wordWrap = false;
        labelText.autoSize = "left";
        labelText.text = label;

        if (labelText._width > maxTextWidth) {
            labelText.wordWrap = true;
            labelText._width = maxTextWidth;
        }

        if (item.bg != undefined) {
            item.bg._width = Math.max(minBgWidth, labelText._width + bgPaddingX);
            item.bg._height = labelText._height + bgPaddingY;
            labelText._x = Math.round((item.bg._width - labelText._width) / 2);
            labelText._y = Math.round((item.bg._height - labelText._height) / 2);
        }

        item._y = y;

        var menu:ChoiceMenu = this;
        item.onRelease = function():Void {
            menu.close();
            if (menu.onSelect != undefined) {
                menu.onSelect(label);
            }
        };

        return item;
    }
}
