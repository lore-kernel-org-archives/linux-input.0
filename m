Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841332;
	b=gmBPfFFkaK9tzSlCb7lzIXKnC3IRVJ9Mj7JN19X8MJyr024dqybW0Xwoo1fzR5FRdPkH
	 eynT8clb/PXn+mwpr8J5mLIkDuU/MiaECRWxKVYgadpXze0fxTZ/XBjUjBhpeWMBx2Gy8
	 Smenk+wNdjnY2cAgbsO5vCIi3RJR6Z+x2OeVIwDe4ePXTDyly6xj2QQ00Qqbqb5TVlTJ2
	 nuFfWrCsJzMNltGBCGQ5Rpy/bjmdG2I9yZBZyvwayRl/nNMrtmyG9dYvQnTk7ynOj+nKT
	 csrJ/JuFRGgQiVa+aHN0HeCGTLgwfKHCrWMYIk/7Wor5L2hB/4etSGzyLONPDFT7+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5cH8F3oixjdKx0zcfgiMd05MhstrrAFMViwlpf3wMZA=;
	b=Dfeg/IJJDDT4E8qEZ9GoJrk0L2DtnUKlOpbiHHyTrrFPVUU7i3NgRlDKQ9QQYj9fpqRu
	 7kWM91FmaGJt8WFIAxdQhacl8Jgmu8r4XTZ4SyXRuVJCChfe3BjNALZhQkRwTK1c9QXcG
	 ypSzNR0l4AhYlDH9VYahJwxu3X0tvu97dAZllDZdHg/KhfJyLodW2szDLMJE8QShSgmOi
	 npO9wkBTrSLLVd2eArDYIoZpSSGPCypUfWBbEJu/xNslXE3IHlcEwLstdLT6GvHqbGOUm
	 hA2QvZgGDOKtRD3YCDT82U0dWU7MVihF8wy1GaB28fugHshQRzvHq5YfKd/JpEL7PMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QUP0HIXw;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64909606A6B3
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64909606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QUP0HIXw
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-716c0217635so168525eaf.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841331; x=1797446131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cH8F3oixjdKx0zcfgiMd05MhstrrAFMViwlpf3wMZA=;
        b=QUP0HIXwtukBnl+9ge8LJdfUVcmpWb3mJQftkY1XsBeytrgcHvDTEJUpN2Yg+Q55Jq
         aQl5vz9uhOZ2y6p2Vshn0cRfKTe/lpF/Khv725B3gLW1U0dQFA4EAb60rwH8kCvBd36c
         gD5K4po5qkcJ8p+kHtg913y4KEc3zf3yIOer5i4EOqm6wCyX9dIcpkO2R0eH47B196cc
         SV6hC9O7TNPPOI11PpM2+TpzoFYA5d0YP3BFQKaY1j4CeTbIXP0Nj0HQ47nTpS5o29a6
         XcEGJNz8vVGDvykzClzok4buL8QuDZuYqWJ6uGuxeUYLmTZbP618HODWrZA306NVh6fp
         ALHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841331; x=1797446131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5cH8F3oixjdKx0zcfgiMd05MhstrrAFMViwlpf3wMZA=;
        b=WIpzYWh3fZKZl/A/27BmYq0HhemsNP/2SflK/9bFGcs2EFfSwf0BJbQ4n1zoUpZFHQ
         RUUi8ggC6x6bvIcDIx9C5PhE1N1MK5l31vrMrFq68o+qr5E7zCaum3jO4HtLXftmLbyS
         bZssqP+PZ/G7biPfWg7l4538M/NGprUvY/wsHZfQ2NQQzaWdJ6VUC3rhZ3KTM8ZzZNms
         oxBb2sUoGCBj0/as/v3dFVBfzp3c8CbM8arYCdUCv0n5ahgOsQ/bCJgjxd+0yOskJ7Fr
         k4eZxj4NwSoMIkPwXncVRw/uH7/HDo8qqKrLsyCrCA51rs3Y9CLi+0JnURHOpD00OprP
         J/cw==
X-Forwarded-Encrypted: i=1; AL+hErEZThDaBZrJ8r3RaF6rW76zMCMwXQRgtp0OIsIZ2awR2qoEtLH+nUypLSNlEVRyv/yfMZUACn5eaDlg6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3fiwpoj0zM9PQ61mAf7L2ayfh1cuue+HuqJHs8PCliXyFACyS
	mVoJJ7rAZpA5fbE9KRvfP2CZI4wcG66eXc1Hun92AXl+9ZZgt72Uj7OJJifp61PZjSs=
X-Gm-Gg: AZFdTZcDP6LcirRn260e/o8dK8WK2xr+9LjRm6PLbtvRAnEW6FQqmxcxccb924NRssT
	eoibJV/gG87yibr+fg0sATz/Sg8Jg+iyF/B17PRHsG10hlRIZSVjtRadaH+ZZ7MjdTcTeAvLm4x
	u9Dlo7fQO5RsU8Fvx28JtAycTOUfKuLW2FwDP5nur7YqF2cAqRtkxm1WBQf8cNZD9UTtvprDoiG
	R6O5b62gqRh9qoa8zzA7G5VZEgGSEt4ByWXCS+FAj6ydVQedpoXwZZRiGGVjSqOdSKtLpL34wXg
	Le64ib2T01ISO+u+GtrzNQ1W2O9+ZR/unmyLzHT5BaS/9qF11biIa0HlSKwlbtEjs7Sn+8d1N99
	ygi8eaZBgxko7e0bbW6Wsj2FHa89ORYGqipNhU4PP5OlOFQYRhKivnzeE0KhUWCmWQVpCq9wuA4
	rz0w3CbwLTxuSeVZeMDh3weVS+Y4edoMsHVgAAgb0JwC2iag/Yb/OBcVCc5QEBlE0ENH3Z27fUz
	AIQHv/9SIDJxeGSZMPcRXNBqO1i9dpLi/kgr6GJ2jJNuKOzDFD+IVADdATDiSjXi8O9ys6GktKQ
	5lIgI6OrFIH/H83DqMRxga3SiVQMcAig4qqjZMo5Soc+FdwbzqcSvrF81l1STg8M63SttNB3YbX
	5ifaZDEibJLMqNg/fZnIbrIBO7Wgu3F58ONxrn1i5jBMoFfU=
X-Received: by 2002:a05:6820:604:b0:71a:facc:5a2b with SMTP id 006d021491bc7-71c37bb0157mr267473eaf.35.1796841331319;
        Wed, 09 Dec 2026 10:35:31 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac68b6esm2974259eaf.4.2026.12.09.10.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:25 -0700
Subject: [PATCH v2 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-nowait-tty-v2-3-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
In-Reply-To: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.15.2

IOCB_NOWAIT is the per-call form of O_NONBLOCK, set by RWF_NOWAIT and
by io_uring. Make tty_io_nonblock() cover it, which takes care of n_tty
and n_hdlc.

Getting the ldisc reference waited out a line discipline change, even
for O_NONBLOCK. Fail with -EAGAIN there for O_NONBLOCK and IOCB_NOWAIT,
a blocking read or write still waits.

The write side only looked at O_NDELAY for the write lock, and n_tty
only at O_NONBLOCK for atomic_read_lock. Both use tty_io_nonblock() now.
That also means a blocking read or write that finds either lock
contended while a line discipline change is pending gets -EAGAIN, like
it already does once it's inside the ldisc.

IOCB_NOWAIT on a file that isn't O_NONBLOCK is an attempt at a blocking
read, and a blocking non-canonical read with VMIN set and no timer
doesn't return less than VMIN. Fail such a read with -EAGAIN until that
much is there, which is when poll reports the tty as readable too. With
O_NONBLOCK a short read is returned, as before.

A nonblocking reader that finds atomic_read_lock held gets -EAGAIN, and
nothing tells it when input is left once the lock is dropped. Issue a
wakeup for that case.

n_tty still flushes pending input work before deciding there's nothing
to read, for IOCB_NOWAIT as well. poll does the same.

serport's read waits until the serio port is closed, return -EAGAIN
for IOCB_NOWAIT instead.

IOCB_NOWAIT can still sleep on short held locks like termios_rwsem, as
O_NONBLOCK does.

Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/input/serio/serport.c |  5 ++++-
 drivers/tty/n_tty.c           | 49 ++++++++++++++++++++++++++++++++++++++++---
 drivers/tty/tty_io.c          | 43 +++++++++++++++++++++++++++++--------
 include/linux/tty.h           |  4 +++-
 4 files changed, 87 insertions(+), 14 deletions(-)

diff --git a/drivers/input/serio/serport.c b/drivers/input/serio/serport.c
index 4a82dbc27444..afa126e28066 100644
--- a/drivers/input/serio/serport.c
+++ b/drivers/input/serio/serport.c
@@ -146,7 +146,7 @@ static void serport_ldisc_receive(struct tty_struct *tty, const u8 *cp,
 /*
  * serport_ldisc_read() just waits indefinitely if everything goes well.
  * However, when the serio driver closes the serio port, it finishes,
- * returning 0 characters.
+ * returning 0 characters. IOCB_NOWAIT can't wait for that.
  */
 
 static ssize_t serport_ldisc_read(struct tty_struct *tty, struct kiocb *iocb,
@@ -155,6 +155,9 @@ static ssize_t serport_ldisc_read(struct tty_struct *tty, struct kiocb *iocb,
 	struct serport *serport = tty->disc_data;
 	struct serio *serio;
 
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return -EAGAIN;
+
 	if (test_and_set_bit(SERPORT_BUSY, &serport->flags))
 		return -EBUSY;
 
diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index 4cb73c587df2..5e9f2a8cf89d 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2130,6 +2130,20 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
 	return 1;
 }
 
+/*
+ * Is there input for a read to make a start on? @want is above 1 for a read
+ * that can't return less than that, see n_tty_read().
+ */
+static bool n_tty_read_ready(const struct tty_struct *tty, size_t want)
+{
+	const struct n_tty_data *ldata = tty->disc_data;
+
+	if (want > 1 && !ldata->icanon)
+		return ldata->commit_head - ldata->read_tail >= want;
+
+	return input_available_p(tty, 0);
+}
+
 /**
  * n_tty_read		-	read function for tty
  * @tty: tty device
@@ -2165,6 +2179,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	long timeout;
 	bool packet;
 	size_t old_tail;
+	size_t want = 1;
 
 	retval = job_control(tty, iocb);
 	if (retval < 0)
@@ -2173,7 +2188,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	/*
 	 *	Internal serialization of reads.
 	 */
-	if (iocb->ki_filp->f_flags & O_NONBLOCK) {
+	if (tty_io_nonblock(tty, iocb)) {
 		if (!mutex_trylock(&ldata->atomic_read_lock))
 			return -EAGAIN;
 	} else {
@@ -2196,6 +2211,17 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	}
 
 	packet = tty->ctrl.packet;
+
+	/*
+	 * IOCB_NOWAIT on a blocking file is an attempt at a blocking read.
+	 * Unlike O_NONBLOCK, it can't return less than VMIN when there's no
+	 * timer. Don't start on the input before all of it is there, which is
+	 * when n_tty_poll() reports it too.
+	 */
+	if ((iocb->ki_flags & IOCB_NOWAIT) &&
+	    !(iocb->ki_filp->f_flags & O_NONBLOCK) && minimum > 1 && !time)
+		want = min_t(size_t, minimum, count - packet);
+
 	old_tail = ldata->read_tail;
 
 	add_wait_queue(&tty->read_wait, &wait);
@@ -2237,7 +2263,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 			break;
 		}
 
-		if (!input_available_p(tty, 0)) {
+		if (!n_tty_read_ready(tty, want)) {
 			/*
 			 * The input was flushed while termios_rwsem was
 			 * dropped for the copy above. Don't wait for more if
@@ -2248,9 +2274,17 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 			up_read(&tty->termios_rwsem);
 			tty_buffer_flush_work(tty->port);
 			down_read(&tty->termios_rwsem);
-			if (!input_available_p(tty, 0)) {
+			if (!n_tty_read_ready(tty, want)) {
 				int ret = n_tty_wait_for_input(tty, iocb, &wait,
 							       &timeout);
+				/*
+				 * Nothing more is coming, don't hold out for
+				 * VMIN. Return what's there, if anything.
+				 */
+				if (ret <= 0 && ret != -EAGAIN && want > 1) {
+					want = 1;
+					continue;
+				}
 				if (ret <= 0) {
 					retval = ret;
 					break;
@@ -2258,6 +2292,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 				continue;
 			}
 		}
+		want = 1;
 
 		if (ldata->icanon && !L_EXTPROC(tty)) {
 			if (canon_copy_from_read_buf(tty, &kb, &nr)) {
@@ -2305,6 +2340,14 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	remove_wait_queue(&tty->read_wait, &wait);
 	mutex_unlock(&ldata->atomic_read_lock);
 
+	/*
+	 * A nonblocking reader that didn't get atomic_read_lock isn't told
+	 * about input that was already there. Let it know if some is left.
+	 */
+	if (waitqueue_active(&tty->read_wait) && input_available_p(tty, 1))
+		wake_up_interruptible_poll(&tty->read_wait,
+					   EPOLLIN | EPOLLRDNORM);
+
 	if (kb != kbuf) {
 		size_t n = kb - kbuf, c;
 
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 68786aad537e..76ecc1a44177 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -823,6 +823,33 @@ static void tty_update_time(struct tty_struct *tty, bool mtime)
 	}
 }
 
+/*
+ * Get the ldisc for a read or write. Waits for an ldisc change to finish,
+ * unless the I/O is O_NONBLOCK or IOCB_NOWAIT, then it fails with -EAGAIN.
+ * Returns NULL with @ret untouched if the tty is hung up.
+ *
+ * Not tty_io_nonblock(), a pending ldisc change is no reason to fail blocking
+ * I/O that doesn't hold the ldisc yet, and so isn't holding up the change.
+ */
+static struct tty_ldisc *tty_ldisc_ref_io(struct tty_struct *tty,
+					  struct kiocb *iocb, ssize_t *ret)
+{
+	struct tty_ldisc *ld;
+
+	if (!(iocb->ki_filp->f_flags & O_NONBLOCK) &&
+	    !(iocb->ki_flags & IOCB_NOWAIT))
+		return tty_ldisc_ref_wait(tty);
+
+	if (!ldsem_down_read_trylock(&tty->ldisc_sem)) {
+		*ret = -EAGAIN;
+		return NULL;
+	}
+	ld = tty->ldisc;
+	if (!ld)
+		ldsem_up_read(&tty->ldisc_sem);
+	return ld;
+}
+
 /**
  * tty_read - read method for tty device files
  * @iocb: kernel I/O control block
@@ -841,19 +868,16 @@ static ssize_t tty_read(struct kiocb *iocb, struct iov_iter *to)
 	struct inode *inode = file_inode(file);
 	struct tty_struct *tty = file_tty(file);
 	struct tty_ldisc *ld;
-	ssize_t ret;
+	ssize_t ret = 0;
 
 	if (tty_paranoia_check(tty, inode, "tty_read"))
 		return -EIO;
 	if (!tty || tty_io_error(tty))
 		return -EIO;
 
-	/* We want to wait for the line discipline to sort out in this
-	 * situation.
-	 */
-	ld = tty_ldisc_ref_wait(tty);
+	ld = tty_ldisc_ref_io(tty, iocb, &ret);
 	if (!ld)
-		return hung_up_tty_read(iocb, to);
+		return ret ? ret : hung_up_tty_read(iocb, to);
 	ret = -EIO;
 	if (ld->ops->read)
 		ret = ld->ops->read(tty, iocb, to);
@@ -892,7 +916,7 @@ static ssize_t iterate_tty_write(struct tty_ldisc *ld, struct tty_struct *tty,
 	size_t chunk, count = iov_iter_count(from);
 	ssize_t ret, written = 0;
 
-	ret = tty_write_lock(tty, iocb->ki_filp->f_flags & O_NDELAY);
+	ret = tty_write_lock(tty, tty_io_nonblock(tty, iocb));
 	if (ret < 0)
 		return ret;
 
@@ -983,9 +1007,10 @@ static ssize_t file_tty_write(struct kiocb *iocb, struct iov_iter *from)
 	/* Short term debug to catch buggy drivers */
 	if (tty->ops->write_room == NULL)
 		tty_err(tty, "missing write_room method\n");
-	ld = tty_ldisc_ref_wait(tty);
+	ret = 0;
+	ld = tty_ldisc_ref_io(tty, iocb, &ret);
 	if (!ld)
-		return hung_up_tty_write(iocb, from);
+		return ret ? ret : hung_up_tty_write(iocb, from);
 	if (!ld->ops->write)
 		ret = -EIO;
 	else
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 3f95238aa0c4..11cabee2650f 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -299,7 +299,8 @@ struct tty_file_private {
  *
  * @TTY_LDISC_CHANGING:
  *	Line discipline for this TTY is being changed. I/O should not block
- *	when this is set. Use tty_io_nonblock() to check.
+ *	when this is set. Use tty_io_nonblock() to check, it also covers
+ *	O_NONBLOCK and IOCB_NOWAIT.
  *
  * @TTY_LDISC_HALTED:
  *	Line discipline for this TTY was stopped. No work should be queued to
@@ -323,6 +324,7 @@ enum tty_struct_flags {
 static inline bool tty_io_nonblock(struct tty_struct *tty, struct kiocb *iocb)
 {
 	return iocb->ki_filp->f_flags & O_NONBLOCK ||
+		iocb->ki_flags & IOCB_NOWAIT ||
 		test_bit(TTY_LDISC_CHANGING, &tty->flags);
 }
 

-- 
2.55.0

