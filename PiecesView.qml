import QtQuick

Rectangle {
    id: piecesView
    height : piecesBar1.height * 10
    width : piecesBar1.width

    property int turn : 10

    onTurnChanged: {
        if(turn === 0){
            resultPiecesBar.revealResult();
        }
    }

    function reset(){
        piecesBar10.reset()
        piecesBar9.reset()
        piecesBar8.reset()
        piecesBar7.reset()
        piecesBar6.reset()
        piecesBar5.reset()
        piecesBar4.reset()
        piecesBar3.reset()
        piecesBar2.reset()
        piecesBar1.reset()

        turn = 10;
    }

    function setPieceBarColor(p1, p2, p3, p4){
        var pieceBar;
        switch(turn){
            case 10 : pieceBar = piecesBar10;break
            case 9 : pieceBar = piecesBar9;break
            case 8 : pieceBar = piecesBar8;break
            case 7 : pieceBar = piecesBar7;break
            case 6 : pieceBar = piecesBar6;break
            case 5 : pieceBar = piecesBar5;break
            case 4 : pieceBar = piecesBar4;break
            case 3 : pieceBar = piecesBar3;break
            case 2 : pieceBar = piecesBar2;break
            case 1 : pieceBar = piecesBar1;break
        }
        pieceBar.setChoices(p1,p2,p3,p4)        
    }

    Column{
        id: piecesBarsView
        PiecesBar{id:piecesBar1 ;}
        PiecesBar{id:piecesBar2 ;}
        PiecesBar{id:piecesBar3 ;}
        PiecesBar{id:piecesBar4 ;}
        PiecesBar{id:piecesBar5 ;}
        PiecesBar{id:piecesBar6 ;}
        PiecesBar{id:piecesBar7 ;}
        PiecesBar{id:piecesBar8 ;}
        PiecesBar{id:piecesBar9 ;}
        PiecesBar{id:piecesBar10 }
    }
}
