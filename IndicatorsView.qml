import QtQuick

Rectangle {
    id: indicatorsView
    height : pieceSize * 15
    width : pieceSize * 1.5
    color : "whitesmoke"

    // property bool p1Found : false
    // property bool p2Found : false
    // property bool p3Found : false
    // property bool p4Found : false

    property bool r1Found : false
    property bool r2Found : false
    property bool r3Found : false
    property bool r4Found : false

    function reset(){
        indicatorsSquare10.reset();
        indicatorsSquare9.reset();
        indicatorsSquare8.reset();
        indicatorsSquare7.reset();
        indicatorsSquare6.reset();
        indicatorsSquare5.reset();
        indicatorsSquare4.reset();
        indicatorsSquare3.reset();
        indicatorsSquare2.reset();
        indicatorsSquare1.reset();
    }

    function setIndicatorsSquareColor(p1, p2, p3, p4, r1, r2, r3, r4){
        var indicatorsSquare;
        switch(piecesView.turn){
            case 10 : indicatorsSquare = indicatorsSquare10;break
            case 9 : indicatorsSquare = indicatorsSquare9;break
            case 8 : indicatorsSquare = indicatorsSquare8;break
            case 7 : indicatorsSquare = indicatorsSquare7;break
            case 6 : indicatorsSquare = indicatorsSquare6;break
            case 5 : indicatorsSquare = indicatorsSquare5;break
            case 4 : indicatorsSquare = indicatorsSquare4;break
            case 3 : indicatorsSquare = indicatorsSquare3;break
            case 2 : indicatorsSquare = indicatorsSquare2;break
            case 1 : indicatorsSquare = indicatorsSquare1;break
        }
        // console.log("Pieces : " +p1.color+" "+p2.color+" "+p3.color+" "+p4.color)
        // console.log("Results : "+r1.color+" "+r2.color+" "+r3.color+" "+r4.color)

        var nbGoodPlaces = checkNbGoodPlaces(p1.color, p2.color, p3.color, p4.color, r1.color, r2.color, r3.color, r4.color)
        var nbWrongPlaces = checkNbWrongPlaces(p1.color, p2.color, p3.color, p4.color, r1.color, r2.color, r3.color, r4.color)

        indicatorsSquare.setIndicators(nbGoodPlaces, nbWrongPlaces)

        if(nbGoodPlaces === 4) return true;
        else return false;
    }

    function checkNbGoodPlaces(p1, p2, p3, p4, r1, r2, r3, r4){
        var result = 0;

        // if(p1 === r1){
        //     result++;
        //     // p1Found = true;
        //     r1Found = true;
        // }

        // if(p2 === r2) {
        //     result++;
        //     // p2Found = true;
        //     r2Found = true;
        // }
        // if(p3 === r3) {
        //     result++;
        //     // p3Found = true;
        //     r3Found = true;
        // }
        // if(p4 === r4) {
        //     result++;
        //     // p4Found = true;
        //     r4Found = true;
        // }

        result = mvdlg.checkNbGoodPlaces(p1, p2, p3, p4, r1, r2, r3, r4);
        return result;
    }

    function checkNbWrongPlaces(p1, p2, p3, p4, r1, r2, r3, r4){
        var result = 0;
/*
        // if( !p1Found && ((!p2Found && (p1 === r2)) || (!p3Found && (p1 === r3)) || (!p4Found && (p1 === r4)) )){
        //     result++;
        //     // console.log("Found p1 in another place")
        //     p1Found = true;
        // }
        // if( !p2Found && ((!p1Found && (p2 === r1)) || (!p3Found && (p2 === r3)) || (!p4Found && (p2 === r4)) )) {
        //     result++;
        //     // console.log("Found p2 in another place")
        //     p2Found = true;
        // }
        // if( !p3Found && ((!p1Found && (p3 === r1)) || (!p2Found && (p3 === r2)) || (!p4Found && (p3 === r4)) )) {
        //     result++;
        //     // console.log("Found p3 in another place")
        //     p3Found = true;
        // }
        // if( !p4Found && ((!p1Found && (p4 === r1)) || (!p2Found && (p4 === r2)) || (!p4Found && (p4 === r3)) )) {
        //     result++;
        //     // console.log("Found p4 in another place")
        //     p4Found = true;
        // }

        // || (!p3Found && (p1 === r3)) || (!p4Found && (p1 === r4)) )){
        if( !r1Found ) {
            if (!r2Found && (p1 === r2)) {
                result++;
                // console.log("Found p1 in another place")
                r2Found = true;
            }else if(!r3Found && (p1 === r3)){
                result++;
                r3Found = true;
            }else if(!r4Found && (p1 === r4)){
                result++;
                r4Found = true;
            }
        }
        // || (!p4Found && (p2 === r4)) )) {
        if( !r2Found ) {
            if(!r1Found && (p2 === r1))  {
                result++;
                r1Found = true;
            }
            else if (!r3Found && (p2 === r3)) {
                result++;
                r3Found = true;
            }
            else if (!r4Found && (p2 === r4)) {
                result++;
                r4Found = true;
                // console.log("Found r4 in another place")
            }
        }
        //  ||  )) {
        if( !r3Found ){
            if (!r1Found && (p3 === r1)){
                result++;
                // console.log("Found p3 in another place")
                r1Found = true;
            }else if (!r2Found && (p3 === r2)) {
                result++;
                r2Found = true;
            }else if (!r4Found && (p3 === r4)){
                result++;
                r4Found = true;
            }
        }
        // (!p4Found && (p4 === r3)) )) {
        if( !r4Found ) {
            if(!r1Found && (p4 === r1)) {
                result++;
                r1Found = true;
            }else if (!r2Found && (p4 === r2)) {
                result++;
                r2Found = true;
            }else if (!r3Found && (p4 === r3)) {
                result++;
                r3Found = true;
            }
            // console.log("Found p4 in another place")
        }

        // p1Found = false;
        // p2Found = false;
        // p3Found = false;
        // p4Found = false;

        r1Found = false;
        r2Found = false;
        r3Found = false;
        r4Found = false;
*/
        result = mvdlg.checkNbWrongPlaces();

        return result;
    }

    Column{
        id: indicatorsSquareView
        spacing: pieceSize / 2
        anchors.left: parent.left
        anchors.leftMargin: pieceSize / 4
        anchors.top: parent.top
        anchors.topMargin: pieceSize / 4

        IndicatorsSquare{id:indicatorsSquare1 }
        IndicatorsSquare{id:indicatorsSquare2 }
        IndicatorsSquare{id:indicatorsSquare3 }
        IndicatorsSquare{id:indicatorsSquare4 }
        IndicatorsSquare{id:indicatorsSquare5 }
        IndicatorsSquare{id:indicatorsSquare6 }
        IndicatorsSquare{id:indicatorsSquare7 }
        IndicatorsSquare{id:indicatorsSquare8 }
        IndicatorsSquare{id:indicatorsSquare9 }
        IndicatorsSquare{id:indicatorsSquare10 }
    }
}
