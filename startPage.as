var saveData:SharedObject;
var init_check = false;

this.onEnterFrame = function() {
    if (!init_check) {
        _root.saveData = SharedObject.getLocal("myGameSave");
        if (saveData.data.coal_opened != undefined) {
            _root.coal_opened = saveData.data.coal_opened;
        }
        if (saveData.data.walnut_opened != undefined) {
            _root.walnut_opened = saveData.data.walnut_opened;
        }
        init_check = true;
    }
    if (_root.key == undefined) {
        _root.key = "error";
        _root.gotoAndStop("chat");
        _root.curr_episode = 0;
        delete this.onEnterFrame;
    } 
    else if (_root.key == "intro") {
        _root.gotoAndStop("wait");
        delete this.onEnterFrame;
    } 
    else if (_root.key == "coal_gift") {
        if (_root.walnut_opened) {
            _root.curr_episode = 3;
        } else {
            _root.curr_episode = 1;
        }
        _root.saveData.data.coal_opened = true;
        saveData.flush();
        _root.gotoAndStop("chat");
        delete this.onEnterFrame;
  	} 
    else if (_root.key == "fav_walnuts") {
        if (_root.coal_opened) {
            _root.curr_episode = 3;
        } else {
            _root.curr_episode = 2;
        }
        _root.saveData.data.walnut_opened = true;
        saveData.flush();
        _root.gotoAndStop("chat");
        delete this.onEnterFrame;
	  } 
    else if (_root.key == "santa_letter") {
        _root.curr_episode = 0;
        _root.gotoAndStop("chat");
        delete this.onEnterFrame;
    } 
    else {
        // something went wrong
        _root.gotoAndStop("wait");
        delete this.onEnterFrame;
    }
};
