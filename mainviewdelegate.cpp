#include "mainviewdelegate.h"

MainViewDelegate::MainViewDelegate(QObject *parent)
    : QObject{parent}
{}

QColor MainViewDelegate::getColor()
{
    return m_color;
}
void MainViewDelegate::setColor(QColor color)
{
    m_color = color;
}



void MainViewDelegate::checkColors(QColor p1Color, QColor p2Color, QColor p3Color, QColor p4Color)
{
    std::cout << p1Color.name().toStdString() << std::endl;
    std::cout << p2Color.name().toStdString() << std::endl;
    std::cout << p3Color.name().toStdString() << std::endl;
    std::cout << p4Color.name().toStdString() << std::endl;

    QVariant returnedValue("return");
    QVariant turnVar(this->turn);
    QVariant color1 (p1Color);
    QVariant color2 (p2Color);
    QVariant color3 (p3Color);
    QVariant color4 (p4Color);
    QMetaObject::invokeMethod(piecesViewQmlObject, "setPieceBarColor",
                                Q_RETURN_ARG(QVariant, returnedValue),
                                Q_ARG(QVariant, turnVar),
                                Q_ARG(QVariant, color1),
                                Q_ARG(QVariant, color2),
                                Q_ARG(QVariant, color3),
                                Q_ARG(QVariant, color4) );

    // std::cout <<  "Try to set colors at turn " <<  turn;
    // piecesBarDelegateList.at(turn)->setColor1(p1Color);
    // piecesBarDelegateList.at(turn)->setColor2(p2Color);
    // piecesBarDelegateList.at(turn)->setColor3(p3Color);
    // piecesBarDelegateList.at(turn)->setColor4(p4Color);

    // setColor(p1Color);
    turn--;
}


void MainViewDelegate::getMessage()
{
    std::cout << "Coucou" << std::endl;
}


void MainViewDelegate::displayResult() const
{
    std::cout << " ========== Result : ";
    for(auto r: resultColors){
        std::cout << r.name().toStdString() << " ";
    }
    std::cout << std::endl;
}
void MainViewDelegate::displayPlayer() const
{
    std::cout << " ========== Player : ";
    for(auto p: playerColors){
        std::cout << p.name().toStdString() << " ";
    }
    std::cout << std::endl;
}


// void MainViewDelegate::clearColors()
// {

// }


int MainViewDelegate::checkNbGoodPlaces(QColor p1Color, QColor p2Color, QColor p3Color, QColor p4Color,
                                         QColor r1Color, QColor r2Color, QColor r3Color, QColor r4Color)
{

    int result = 0;
    std::vector<int> goodPlaceVector;

    resultColors.clear();
    resultColors.append(r1Color);
    resultColors.append(r2Color);
    resultColors.append(r3Color);
    resultColors.append(r4Color);

    playerColors.clear();
    playerColors.append(p1Color);
    playerColors.append(p2Color);
    playerColors.append(p3Color);
    playerColors.append(p4Color);

    std::cout << " +++ Before : In checkGoodPlace +++" << std::endl;
    displayResult();
    displayPlayer();
    std::cout << std::endl;

    for(int i =0 ; i< playerColors.size() ; i++){
        if(resultColors.at(i) == playerColors.at(i)){
            //result++;
            goodPlaceVector.push_back(i);
            // resultColors.removeAt(i);
            // playerColors.removeAt(i);
        }
    }

    // for (auto playerColor : playerColors){
    //     for(auto resultColor : resultColors){
    //         if(playerColor == resultColor){
    //             result++;
    //         }
    //     }
    // }

    std::cout << " +++ In checkGoodPlace +++" << std::endl;
    for(int i = 0 ; i< goodPlaceVector.size(); i++){
        //resultColors.removeAt(goodPlaceVector.at(i));
        //playerColors.removeAt(goodPlaceVector.at(i));
        resultColors.replace(goodPlaceVector.at(i), QColor(Qt::lightGray));
        playerColors.replace(goodPlaceVector.at(i), QColor(Qt::lightGray));
        std::cout << "\t\tTry to Remove " << goodPlaceVector.at(i)  << std::endl;
    }

    std::cout << " +++ After : In checkGoodPlace +++" << std::endl;
    displayResult();
    displayPlayer();
    std::cout << std::endl;

    return goodPlaceVector.size();
    // return result;
}


int MainViewDelegate::checkNbWrongPlaces()
{

    int result{0};

    // std::cout << "checkNbWrongPlaces" << std::endl;

    for(int i =0 ; i< playerColors.size() ; i++){
        for(int j =0 ; j < resultColors.size() ; j++){
            if( (playerColors.at(i) == resultColors.at(j)) &&
                (playerColors.at(i) != QColor(Qt::lightGray)) &&
                (resultColors.at(j) != QColor(Qt::lightGray))
                ){

                resultColors.replace(j,QColor(Qt::lightGray));
                playerColors.replace(i,QColor(Qt::lightGray));

                result++;
            }
        }
    }



    // std::cout << " +++ In checkWrongPlace +++" << std::endl;
    // displayResult();
    // displayPlayer();
    // std::cout << std::endl;

    return result;
}
