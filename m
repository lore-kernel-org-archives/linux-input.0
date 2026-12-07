Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679167;
	b=Bpp4F13aVar+/dsdt2CAr4ifBxRBbW4ZATFkE0SK1+NCRW41y7+slhgnVNgU9s6rKJuj
	 y5Kt3qfb7SkaR8CgBdGc7m34vriddY3xAuHpKQgl2/H+G9dZMeK6EWXFPNx4lIxAh5OXs
	 UpFL0ei89lxoUo8/2TzeXKkmW06++eBrmNEZI30PzsweUyE7icVnJ8MDU4T56l70U4BUZ
	 O2BmtAm8rOoTp+il929FRet9nKwvxoroeYHD5C++04PBirN+YFtYBA/qZlHeW8EbWVUiy
	 dIRiRaHj5ge5Slv2+0J8lvLxi/Cejtty756/0MMeWgSdU3wcldL9vpC4euRLjQookAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VvVbbK5wUOC/hlcOkBaVIm0BrkocSozt91Djby4EWTE=;
	b=UQTUjC4KuhVwr8FXVoCQIORKw+icHnCyUYmJz3rEfG7sQHVigH7jWc54cNvm1r+d0AoD
	 xja7Gsmij+eb+i28aQsdDCpBEaW+vArcszYx/x10iEs4SibZUAYk/PhBl6ou9P/w0rSa/
	 /0v2EPva12rqlWyaa9g6EQyyVw+BKypuAZzRDgnWxn1GgnDit4SgUF1v6ktvktkp3UDTQ
	 BCawaq1E2NyBxIFJlrWVga6Y7gtLOKwit48UP0Q6Lq9oJxGCWc81gc/JguNA7rdk1F4Ss
	 TPFCjNaUoOhNssTQhDlg1MIkPYundRtnbIP25AKwmevUKmoj4QO2IVJ9JLr/TryY26w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RUkgqJdj;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E1B606A32F
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E1B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RUkgqJdj
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so5611631c88.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679166; x=1797283966; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvVbbK5wUOC/hlcOkBaVIm0BrkocSozt91Djby4EWTE=;
        b=RUkgqJdjxyB/0E+yRGKk671g3D/HDgrH134yUr/yGzvN25K/pbAyZtyiNVVrkhAMGv
         OAkoCMRm2ecohhdDIIBUZk0wN7VXHDi8NwS7pIU3pjOYdA60I+/kCXQJiu2uF1CQ0vK6
         BZjo4pg7UNJOMPB6H1zMgvUUAREb40y3tN+hMQxRsmpmfFLxGKjIqY01Vl0Nw1kl/mQh
         S8AL7MW4NbVpp6wTMJJ1xLs+IoNxYyqrNZp0+n1LPteRA4R1b8cXhdJ3tnyodV1qKWCw
         MChWrt93CukP0c8HMrvLWB6gPln76gcVtNlFhAsHNFZN0rbJIDdLzJzMuhvJPF4lkT+K
         LvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679166; x=1797283966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvVbbK5wUOC/hlcOkBaVIm0BrkocSozt91Djby4EWTE=;
        b=1V54XmZ3NwmYx88kLxmrJlQKU7rvqEm4vAwcJRU1uYbxji+VWZGI7yQEqp2dGjGS3B
         9vmdWwyeFwHvKuWgpWGhr+fRlH3j7wmrdhpG52/7OrzDr9Iz9Yx8KxXNujzmKtBZI0Bu
         YOqRWMppMbF8FScmtPxPZR6V4lJKJCB/HiyJOYEZ19tX/ESdbLeuvYJV3LLCPpS9Dk1D
         h9m/h+WEkPGfe9pOQo7GJcCB7Raqnp8L9GXKq4/X3hcS2iZHaJ9yqiPnjg5wrWH6WLqa
         yONFTpdUHQ9MjOkf0/UnFtXsWyp+cp3/ytym1XtU3NpxDX9h/3MiCnfUtlXURA1niFZ3
         VpJA==
X-Forwarded-Encrypted: i=1; AL+hErFzrFFbRs0vbXX3B1s+UyuXAbG2NvgM/sO+JpW38xLN4IL2CCxcokJmaXPnLbdhtAMl1y7JffIcm+6ZxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpvTfuJje4+a9rN/bRZG/t6e1XGsCcWw4D72caE3nvabzZ7sLH
	w1V1Pczcy9jokl5wBeZJagQmc0RjNpcM1V7J5iqbSRGoAiRWHU6PC4VM1Hz+x6mg9b8=
X-Gm-Gg: AZFdTZfwktC5ESd545+K1vZEPG7ra/njL50IFDcAdtFB0qX+CZ5a0fzaQSySgcfx/Rd
	bFOU2HqhD8+kFRAUCqWq8xbKunman6CETsCDi6AOgon7R6GNE9iWeG6FNEuVc9fRsRPcmUu2XPN
	ZZFW8swdeUQTiuJGWsmuH0eLfEnC59w13P5L504TIo6C8HHT/cwPURloFKhGWrEfnxiaORzcLiY
	wp7gzkNcIxKv8OGXLOUFdjzveIE6RkKWT/5pWRH+HjzvzqNgX6vIChLOc0Q8VitMoQDZZnBSo46
	5O8CtOgSoLqvfU9vbV0ai+McZ+6s+rfnHiXlzmF2eGTNUYHoy71Bz/MbhZDQRZZgHT1bev4biBU
	6O0+kppcug/ITWaPnuKE7OYMQGsbnbIIoJ1cfhT1joRV9IS9xdv5qIeMopPaMd0iJ7iuQPDe74L
	xFJGRqV/hHVsWabhp8uDIEjDNKT7bJFPQ2NwCUvdNLNs3S4CYcvJKnsiFwD3BPHdT2RHuw9RSgC
	cS41xfyYtPNSfd4t3Gw8EHe1egBdzGxkBNyG3bMzFz9egAS+yllJUAvMQ9OH8wm8U73DJJTgxc8
	xOABRaQHOXfgHFfWYvLhCp1LTSa4iTo/+Jm0FvSmLNSP+EIRznTu/NViMRarz5oC+JonWDMo0fc
	V6PSHh8VPe6yBvWZYolSUGCAfCoE7O8Ep+ulc5uE6M5NX9EER
X-Received: by 2002:a05:693c:8085:b0:382:c1cf:163b with SMTP id 5a478bee46e88-387521f7e84mr12164827eec.32.1796679166195;
        Mon, 07 Dec 2026 13:32:46 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:32:41 -0700
Subject: [PATCH 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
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
Message-Id: <20261207-nowait-tty-v1-3-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
In-Reply-To: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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

n_tty flushes pending input work before deciding there's nothing to
read. That's a wait on the flip worker, skip it for IOCB_NOWAIT. The
reader gets a wakeup once the input has been pushed through. That
doesn't hold once the other end of a pty has closed, the read fails
with -EIO instead and the rest of the output would be lost. Flush in
that case too.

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
 drivers/tty/n_tty.c           | 29 +++++++++++++++++++++++------
 drivers/tty/tty_io.c          | 43 ++++++++++++++++++++++++++++++++++---------
 include/linux/tty.h           |  4 +++-
 4 files changed, 64 insertions(+), 17 deletions(-)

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
index dadce16e16b5..9dcb95946d28 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2173,7 +2173,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	/*
 	 *	Internal serialization of reads.
 	 */
-	if (iocb->ki_filp->f_flags & O_NONBLOCK) {
+	if (tty_io_nonblock(tty, iocb)) {
 		if (!mutex_trylock(&ldata->atomic_read_lock))
 			return -EAGAIN;
 	} else {
@@ -2238,12 +2238,29 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 		}
 
 		if (!input_available_p(tty, 0)) {
-			up_read(&tty->termios_rwsem);
-			tty_buffer_flush_work(tty->port);
-			down_read(&tty->termios_rwsem);
+			/*
+			 * Push any pending input through first. IOCB_NOWAIT
+			 * skips that and relies on the wakeup once the input
+			 * is there. Once the other end of a pty has closed
+			 * the read fails with -EIO instead, flush then too.
+			 */
+			bool skip_flush = (iocb->ki_flags & IOCB_NOWAIT) &&
+				!test_bit(TTY_OTHER_CLOSED, &tty->flags);
+
+			if (!skip_flush) {
+				up_read(&tty->termios_rwsem);
+				tty_buffer_flush_work(tty->port);
+				down_read(&tty->termios_rwsem);
+			}
 			if (!input_available_p(tty, 0)) {
-				int ret = n_tty_wait_for_input(tty, iocb, &wait,
-							       &timeout);
+				int ret;
+
+				/* the other end closed after the check above */
+				if (skip_flush &&
+				    test_bit(TTY_OTHER_CLOSED, &tty->flags))
+					continue;
+				ret = n_tty_wait_for_input(tty, iocb, &wait,
+							   &timeout);
 				if (ret <= 0) {
 					retval = ret;
 					break;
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

