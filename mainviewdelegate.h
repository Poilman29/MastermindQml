#ifndef MAINVIEWDELEGATE_H
#define MAINVIEWDELEGATE_H

#include <QObject>
#include <QQmlEngine>
#include <QColor>
#include <QDebug>
#include <iostream>
#include <vector>

#include "piecesbardelegate.h"

class MainViewDelegate : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QColor color READ getColor WRITE setColor NOTIFY colorChanged)
    QML_ELEMENT
public:
    explicit MainViewDelegate(QObject *parent = nullptr);
    Q_INVOKABLE void getMessage();
    Q_INVOKABLE void checkColors(QColor p1Color, QColor p2Color, QColor p3Color, QColor p4Color);

    Q_INVOKABLE int checkNbGoodPlaces(QColor p1Color, QColor p2Color, QColor p3Color, QColor p4Color,
                                      QColor r1Color, QColor r2Color, QColor r3Color, QColor r4Color);

    Q_INVOKABLE int checkNbWrongPlaces();
    
    QColor getColor();
    void setColor(QColor color);

    QObject *piecesViewQmlObject;

    QList<PiecesBarDelegate*> piecesBarDelegateList;


private:    
    QColor m_color;

    QList<QColor> resultColors;
    QList<QColor> playerColors;

    int turn{10};


    void displayResult() const;
    void displayPlayer() const;


signals:
    void colorChanged(QColor color);
};

#endif // MAINVIEWDELEGATE_H
