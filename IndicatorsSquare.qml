import QtQuick

Rectangle{
    id: indicatorsSquare
    height : pieceSize
    width : pieceSize
    border.color: "grey"
    border.width: 3
    anchors.leftMargin: pieceSize/2

    function reset(){
        indicator1.color = "white";
        indicator2.color = "white";
        indicator3.color = "white";
        indicator4.color = "white";
    }

    function setIndicators(nbGood, nbWrong){
        if(nbGood === 0){
            switch(nbWrong){
            case 1 : indicator1.color = "black"; break;
            case 2 : indicator1.color = "black"; indicator2.color = "black";break;
            case 3 : indicator1.color = "black"; indicator2.color = "black";indicator3.color = "black"; break;
            case 4 : indicator1.color = "black"; indicator2.color = "black";indicator3.color = "black";indicator4.color = "black"
            }
        }
        else if(nbGood === 1 ){
            indicator1.color = "red"
            switch(nbWrong){
            case 0: break;
            case 1 : indicator2.color = "black"; break;
            case 2 : indicator2.color = "black"; indicator3.color = "black";break;
            default : indicator2.color = "black"; indicator3.color = "black";indicator4.color = "black"; break;
            }
        }
        else if(nbGood === 2 ){
            indicator1.color = "red";
            indicator2.color = "red";
            switch(nbWrong){
            case 0: break;
            case 1 : indicator3.color = "black"; break;
            default : indicator3.color = "black"; indicator4.color = "black";break;
            }
        }
        else if(nbGood === 3 ){
            indicator1.color = "red";
            indicator2.color = "red";
            indicator3.color = "red";
            if(nbWrong >= 1) indicator4.color = "black";
        }
        else if(nbGood === 4) {
            indicator1.color = "red";
            indicator2.color = "red";
            indicator3.color = "red";
            indicator4.color = "red";

            resultPiecesBar.revealResult();
        }
    }


    IndicatorPiece{
        id:indicator1
        anchors.top:indicatorsSquare.top
        anchors.topMargin : 6
        anchors.left:indicatorsSquare.left
        anchors.leftMargin: 6
    }
    IndicatorPiece{
        id:indicator2
        anchors.top:indicatorsSquare.top
        anchors.topMargin : 6
        anchors.right:indicatorsSquare.right
        anchors.rightMargin: 6
    }
    IndicatorPiece{
        id:indicator3
        anchors.bottom:indicatorsSquare.bottom
        anchors.bottomMargin : 6
        anchors.left:indicatorsSquare.left
        anchors.leftMargin: 6
    }
    IndicatorPiece{
        id:indicator4
        anchors.bottom:indicatorsSquare.bottom
        anchors.bottomMargin : 6
        anchors.right:indicatorsSquare.right
        anchors.rightMargin: 6
    }
}
