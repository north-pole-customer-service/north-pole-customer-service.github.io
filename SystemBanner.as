class SystemBanner {
    public var clip:MovieClip;

    private static var nextId:Number = 0;
    private var paddingX:Number = 16;
    private var paddingY:Number = 6;

    public function SystemBanner(container:MovieClip, text:String, y:Number, containerWidth:Number) {
        nextId++;
        clip = container.attachMovie(
            "SystemBannerSymbol",
            "banner_" + nextId,
            container.getNextHighestDepth()
        );

        var tf:TextField = clip.label;
        tf.multiline = false;
        tf.wordWrap = false;
        tf.autoSize = "left";
        tf.text = text;

        var width:Number = tf._width + (paddingX * 2);
        var height:Number = tf._height + (paddingY * 2);

        if (clip.bg != undefined) {
            clip.bg._x = 0;
            clip.bg._y = 0;
            clip.bg._width = width;
            clip.bg._height = height;
        }

        tf._x = (width - tf._width) / 2;
        tf._y = paddingY;

        clip._x = Math.round((containerWidth - width) / 2);
        clip._y = y;
    }

    public function getHeight():Number {
        return (clip.bg != undefined) ? clip.bg._height : clip._height;
    }
}
