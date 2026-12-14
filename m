Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292594;
	b=2Lu9pbPXEaZPrMwrSyekE9QAHObUxyZ+KCORYt6sTAj1koIIQzWhEjIy+UWzJ9slkabz
	 QRWVflYHdb0ZusBmPXMo0pSvbcmgEdqJb1vXgsnZYsYjivysQtV9iJ9YaBQkLYynoI2p8
	 MepAPsYawN/B9j9m8NssVzXwyH/MBCcH8fhLfctgQZE464FwwmXuTjwwL5lyfOYp/sNcV
	 LflmYhXfCZsj7wQoDgrxBa8cGA39l8mOcRfl67UGObn+90trWoSTwH0QmJFauOwPmCAnq
	 Byzrb45h77ZC8OOQUeoW71SibgT5iGmfBxy/jJm+f1xfOnLzMIA+ZCw+ZbdRTQYbaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zubh6W5l3d4CEXkLpc0IeCElo8MKiK5xOt/dI9bVedw=;
	b=0/2SHDhOl+9KV5l7TSSH5KS9iNMuU9ovYPLU9KhqlLxi1uJH2hhNKwQWEPVz8i+bYHJ5
	 y1wqcW17uTx9DK+MJLgqw4px2dFAERm4V+WasZuSXMK5oMBsmALskhhIjfSmYi6sg+kqr
	 qJWAnMnYGMCkxRwY3kUtCV33wvlcbtsYvcvfTVOCB16JjAdz490wYmzQ2C8jBrufMZEe6
	 Jg8r8fhmwBPx3UbzVTIEHyJD3pfhaPgXemoQVdNdn0wQkn43MGWVT0UyWtaXjc3/uFQZm
	 HE9WiDLxVUeHDbBr0C+JjogGWM45B0RC+zCAwilGOhVOzrdSUbH2zNeRtN5xbnzJXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ez0SVtvk;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6285D606A693
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6285D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ez0SVtvk
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1d18fbb98so1302085ad.3
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292593; x=1797897393; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zubh6W5l3d4CEXkLpc0IeCElo8MKiK5xOt/dI9bVedw=;
        b=ez0SVtvkSfWqwUhfRPEoWhDAWFpSgs+PAtJ63DdnQKxx9zfLK6TIaRKI012S/sclB0
         NNRpQvQMb0oKeaqeJX2LUOFOhQg2dkz7Hh1I1qKTz6sCE7ljbOzbM1X+8CtpGW6pui2m
         4appPEPfl1iXqMp2Y+M7sxlAd72ufn/hXhMe6pDe50niYJLUfevapas2dAPjlXXBmbNl
         PryhHvLFUMzAx3gNELu56odXaksmvLyNvtKj3NzoZo0cE9ZwwdFCp8lFpaxwA/77fzJ/
         CsavEWTUxC+90IT1XD0itHPsYIYxoPj92EFR8WvZXL/ZhNcahvK3PEKqKcWHOVYrnTpE
         o6jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292593; x=1797897393;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zubh6W5l3d4CEXkLpc0IeCElo8MKiK5xOt/dI9bVedw=;
        b=QhrlF4QxoTkwGMKpl+TP26k2r2gHsxvviES4uo5upcMYq1T5sZ6fJ4qOGw8gr0twkd
         WVEuQ1rvm5MN1jBxvJ0Hpj/0HkNc7ruIzPvK2BPWTJgWEGQPv/VV5rpKYPjZxbG1gnPQ
         7lvO3L8JLIi+pNeei2MOD+T8bqt8xFzSoIG5ibE4BPUgTY0dWZSqH5coxL46NSF5Pltb
         HVx0Mas32yYO664LlV1V7ggePmHerowoW7zOL0g2CZSzastoDmfBd5lOKdTPJlfAH49x
         ru7DgFZ6EYUFvAhhE3mESpVy+jy5uniyvDviK81Fp8bRWPrW2ov+ZSGgwP73GJgi4aOW
         Wscw==
X-Forwarded-Encrypted: i=1; AL+hErHmtNXeuW/RIjGNFYkEk8Em8o6wyVbU+HtMAakyIQqqnRi+Zq7lMvf2X3zbRf4gHqskAQ0/0drXlVi0FA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlpRa3UEa8kc6AGxKqxQ0AOtEkkS/ThplEZ1HAN13dEzR1eKiy
	aovQMDWvpgQ4pikWnRS6ZwSwjhTS9QXUjW0RDZ5NRFVE7saBKIMOm1y3ry50+vHNVak=
X-Gm-Gg: AZFdTZeoDJIZyCrJ+9Mi+qprtWIjjQy71L9WJ4V/HnGO30O9+VTnlqcTlHgBxbecT7M
	Vc8Mcy3Y2vAWmiRcxnjZ7s8+RUJs8v4mTnGYx4E7zbu+mtI6nRluMlqU4s+ywRrgoohQzPwaLBY
	Ey8aUI26ifblspGr2LK8dYxTZsbLxHfzVUW5wml2wJ2vBtO48jlc9b5ZSZAasUDeSCA/33qvXEK
	zXJtkm/2tDDDREkvAn143Bsr3YqdPYagQizJgQBSWXTXMRNBP5DvIGKBiF+v5x6T9O+TZKHhMhZ
	DLBF8NzTlaR1NH9vilVW34K5Hbgy5kSfzHIme9DFeekVWy/6grkOv8T/5u18wGqcL2YdyTZxDd9
	gohenvyPUh3xB43wqjR5BTNbo5OyJESebjAK1Sz+isM5g42tlmRogXtFeRIzckl9pk7g9ivXpCz
	fmBt5vXRmPqnNBXsDlcDeOE2Z3gDN64KqxzStsKcXAN4WjDfCXbyqafMytIknRD0o0AWFozC2+1
	7f8wGpXdSc7+8vWSDEPeJ+OTUeuNYiHWRLtqqE8/DheKfMQLLUzQvw9DBd5+wkffDJrpFxpLkt1
	xyBZrjZ7dMkPhnj5Wck0dvx2yBjGemNs3a6HGkxXy7ffxVAkgTnKHyxhFfUII6M7eSATxkmacPp
	d76YYA+T2XLd1Vt7/pwTXMccn9YloLCFYiSmdTetXupTHTL04rbaWYJPCUARK6RjxM/PnMQ==
X-Received: by 2002:a17:903:350d:b0:2f0:5bc6:6bc8 with SMTP id d9443c01a7336-2f4a92b6259mr58101035ad.25.1797292592796;
        Mon, 14 Dec 2026 15:56:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9d12sm380935ad.63.2026.12.14.15.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:56:27 -0700
Subject: [PATCH v3 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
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
Message-Id: <20261214-nowait-tty-v3-3-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
In-Reply-To: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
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
a blocking read or write still waits. Issue a wakeup when the change
is done, so that whoever got -EAGAIN knows to retry.

The write side only looked at O_NDELAY for the write lock, and n_tty
only at O_NONBLOCK for atomic_read_lock. Both use tty_io_nonblock() now.
That also means a blocking read or write that finds either lock
contended while a line discipline change is pending gets -EAGAIN, like
it already does once it's inside the ldisc.

IOCB_NOWAIT on a file that isn't O_NONBLOCK is an attempt at a blocking
read, and a blocking non-canonical read with VMIN set doesn't return
less than VMIN, unless the inter-byte timer expires. Fail such a read
with -EAGAIN until that much is there. Without a timer, that's when
poll reports the tty as readable too. With one, poll reports it once
there's any input, and the caller has to do a blocking read to get the
timer. With O_NONBLOCK a short read is returned, as before.

A nonblocking reader that finds atomic_read_lock held gets -EAGAIN, and
nothing tells it if there's input, a packet mode status change, or a
closed other end left for it once the lock is dropped. Issue a wakeup
for that case.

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
 drivers/input/serio/serport.c |  5 +++-
 drivers/tty/n_tty.c           | 59 ++++++++++++++++++++++++++++++++++++++++---
 drivers/tty/tty_io.c          | 43 ++++++++++++++++++++++++-------
 drivers/tty/tty_ldisc.c       |  3 +++
 include/linux/tty.h           |  4 ++-
 5 files changed, 100 insertions(+), 14 deletions(-)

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
index e4b43a555fba..9873b8402b3b 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2130,6 +2130,30 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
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
+/* Is there anything that n_tty_poll() would report to a reader? */
+static bool n_tty_read_pending(const struct tty_struct *tty)
+{
+	if (input_available_p(tty, 1))
+		return true;
+	if (tty->ctrl.packet && tty->link->ctrl.pktstatus)
+		return true;
+	return test_bit(TTY_OTHER_CLOSED, &tty->flags);
+}
+
 /**
  * n_tty_read		-	read function for tty
  * @tty: tty device
@@ -2166,6 +2190,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	bool packet;
 	bool consumed = false, more;
 	size_t tail;
+	size_t want = 1;
 
 	retval = job_control(tty, iocb);
 	if (retval < 0)
@@ -2174,7 +2199,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	/*
 	 *	Internal serialization of reads.
 	 */
-	if (iocb->ki_filp->f_flags & O_NONBLOCK) {
+	if (tty_io_nonblock(tty, iocb)) {
 		if (!mutex_trylock(&ldata->atomic_read_lock))
 			return -EAGAIN;
 	} else {
@@ -2197,6 +2222,18 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	}
 
 	packet = tty->ctrl.packet;
+
+	/*
+	 * IOCB_NOWAIT on a blocking file is an attempt at a blocking read.
+	 * Unlike O_NONBLOCK, it can't return less than VMIN, and it can't wait
+	 * for the inter-byte timer either. Don't start on the input before
+	 * all of it is there. Without a timer, that's when n_tty_poll()
+	 * reports it too.
+	 */
+	if ((iocb->ki_flags & IOCB_NOWAIT) &&
+	    !(iocb->ki_filp->f_flags & O_NONBLOCK) && minimum > 1)
+		want = min_t(size_t, minimum, count - packet);
+
 	for (;;) {
 		if (!nr) {
 			size_t n = kb - kbuf, c;
@@ -2235,7 +2272,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 			break;
 		}
 
-		if (!input_available_p(tty, 0)) {
+		if (!n_tty_read_ready(tty, want)) {
 			/*
 			 * The input was flushed while termios_rwsem was
 			 * dropped for the copy above. Don't wait for more if
@@ -2251,10 +2288,18 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 			 * while copying to userspace.
 			 */
 			add_wait_queue(&tty->read_wait, &wait);
-			if (!input_available_p(tty, 0)) {
+			if (!n_tty_read_ready(tty, want)) {
 				int ret = n_tty_wait_for_input(tty, iocb, &wait,
 							       &timeout);
 				remove_wait_queue(&tty->read_wait, &wait);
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
@@ -2263,6 +2308,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 			}
 			remove_wait_queue(&tty->read_wait, &wait);
 		}
+		want = 1;
 
 		/* a flush can reset read_tail when termios_rwsem is dropped */
 		tail = ldata->read_tail;
@@ -2313,6 +2359,13 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 
 	mutex_unlock(&ldata->atomic_read_lock);
 
+	/*
+	 * A nonblocking reader that didn't get atomic_read_lock isn't told
+	 * about what was already there. Let it know if something is left.
+	 */
+	if (wq_has_sleeper(&tty->read_wait) && n_tty_read_pending(tty))
+		wake_up_interruptible(&tty->read_wait);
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
diff --git a/drivers/tty/tty_ldisc.c b/drivers/tty/tty_ldisc.c
index 27fe8236f662..a2fd1afc91c7 100644
--- a/drivers/tty/tty_ldisc.c
+++ b/drivers/tty/tty_ldisc.c
@@ -323,6 +323,9 @@ void tty_ldisc_unlock(struct tty_struct *tty)
 	/* Can be cleared here - ldisc_unlock will wake up writers firstly */
 	clear_bit(TTY_LDISC_CHANGING, &tty->flags);
 	__tty_ldisc_unlock(tty);
+	/* nonblocking I/O gets -EAGAIN while this is held, have it retry */
+	wake_up_interruptible(&tty->read_wait);
+	wake_up_interruptible(&tty->write_wait);
 }
 
 static int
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

