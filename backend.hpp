#pragma once

#include <QObject>
#include <QString>
#include <QtQml/qqmlregistration.h>

class Backend : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(QString resultUrl READ resultUrl NOTIFY resultUrlChanged)
    Q_PROPERTY(QString errorMessage READ errorMessage NOTIFY errorMessageChanged)
    Q_PROPERTY(bool busy READ busy NOTIFY busyChanged)

public:
    explicit Backend(QObject *parent = nullptr);

    QString status() const;
    QString resultUrl() const { return m_resultUrl; }
    QString errorMessage() const { return m_errorMessage; }
    bool busy() const { return m_busy; }

    Q_INVOKABLE void transfer(const QString &link, const bool &useCookies = true, const QString &browser = QString());
    Q_INVOKABLE void copyToClipboard();

signals:
    void resultUrlChanged();
    void errorMessageChanged();
    void busyChanged();
    void urlResolved(const QStringList &mediaUrls);
    void resolveFailed(const QString &error);
    void linkReady(const QString &output);

private:
    void setResultUrl(const QString &v);
    void setErrorMessage(const QString &v);
    void setBusy(bool v);

    QString m_resultUrl;
    QString m_errorMessage;
    bool m_busy = false;
};
