#include "backend.hpp"
#include <QProcess>
#include <QGuiApplication>
#include <QClipboard>
#include <QUrl>
#include <QDebug>

Backend::Backend(QObject *parent) : QObject(parent) {}

void Backend::setResultUrl(const QString &v)
{
    if (m_resultUrl == v) return;
    m_resultUrl = v;
    emit resultUrlChanged();
}

void Backend::setErrorMessage(const QString &v)
{
    if (m_errorMessage == v) return;
    m_errorMessage = v;
    emit errorMessageChanged();
}

void Backend::setBusy(bool v)
{
    if (m_busy == v) return;
    m_busy = v;
    emit busyChanged();
}

void Backend::transfer(const QString &link, const bool &useCookies, const QString &browser)
{
    if (m_busy) return;

    const QString target = link.trimmed();
    const QUrl url(target);
    if (!url.isValid() || (url.scheme() != "http" && url.scheme() != "https")) {
        setErrorMessage(tr("Invalid link brah! ;w;"));
        return;
    }

    setErrorMessage({});
    setResultUrl({});
    setBusy(true);

    auto *proc = new QProcess(this);

    connect(proc, &QProcess::finished, this,
            [this, proc](int exitCode, QProcess::ExitStatus status) {
        const QString out = QString::fromUtf8(proc->readAllStandardOutput()).trimmed();
        const QString err = QString::fromUtf8(proc->readAllStandardError()).trimmed();
        proc->deleteLater();
        setBusy(false);

        if (status != QProcess::NormalExit || exitCode != 0 || out.isEmpty()) {
            setErrorMessage(err.isEmpty() ? tr("yt-dlp failed") : err);
        } else {
            setResultUrl(out.section('\n', 0, 0).trimmed());
        }
    });

    connect(proc, &QProcess::errorOccurred, this,
            [this, proc](QProcess::ProcessError e) {
        if (e == QProcess::FailedToStart) {
            setErrorMessage(tr("Could not start yt-dlp. It must be in the PATH, silly >:P"));
            setBusy(false);
            proc->deleteLater();
        }
    });

    QStringList args;

    if(useCookies){
        const QString b = browser.toLower(); 
        args << "--cookies-from-browser" << b;
    }
        args << "-g" << "-f" << "best" << "--no-playlist" << "--" << target;

        proc->start("yt-dlp", args);
                    
}
      

    
void Backend::copyToClipboard()
{
    if (!m_resultUrl.isEmpty())
        QGuiApplication::clipboard()->setText(m_resultUrl);
}
