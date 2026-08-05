import QtQuick

Window {
    id: mainWindow
    height: piecesView.height* 1.5
    width:  piecesView.width * 1.5
    visible: true
    title: qsTr("MasterMind Player View")

    property int pieceSize : 30

    property bool endGame : false

    function setPieceBarColor(pieceBarId, color1, color2, color3, color4){
        console.log("Call from C++ setPieceBarColor in mainWindow !!!!!!!!!!")
    }

    ResultPiecesBar{
        id: resultPiecesBar
        anchors.left: parent.left
        anchors.leftMargin: pieceSize / 2
        anchors.top: parent.top
        anchors.topMargin: pieceSize /2
    }

    PiecesView{
        id: piecesView
        anchors.left: parent.left
        anchors.leftMargin: pieceSize / 2
        anchors.top: resultPiecesBar.bottom
        anchors.topMargin: pieceSize / 2
    }

    IndicatorsView{
        id: indicatorsView
        anchors.left: piecesView.right
        anchors.leftMargin: pieceSize / 2
        anchors.top: piecesView.top
    }

    PlayerChosenPiecesBar{
        id: playerChosenPiecesBar
        anchors.left: parent.left
        anchors.leftMargin: pieceSize / 2
        anchors.top: piecesView.bottom
        anchors.topMargin: pieceSize * 0.75
    }

    ValidatorButton{
        id: validatorButton
        anchors.left : playerChosenPiecesBar.right
        anchors.leftMargin: pieceSize / 2
        anchors.bottom : playerChosenPiecesBar.bottom        
    }

    ChoicePiecesBar{
        id: choicePiecesBar
        anchors.top : playerChosenPiecesBar.bottom
        anchors.topMargin: pieceSize / 2/// TODO fix it on pieces
        // anchors.top: piecesView.bottom                
    }



}
