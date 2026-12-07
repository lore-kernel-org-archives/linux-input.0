Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679165;
	b=fcQrn4pU4JmnkmOqBJfdMgd7/C1ISJBzkIvfvwUTPs2RNoSsmOqcuzVjKVHz/gJu3jpG
	 TJJjRPaUBcmlRyM8NSs860FrSkJgog+jr8IrLupI+cXVcS86OgLVPEOIeEdjAtHY76jpV
	 +/z2jGhabhSWyO0IszkMZWLTnUNmsUMB48KHLmf7x0O6QpCIhQIOh767b1UjdtGik/Upz
	 lRNMXHp8Nc6JYsB3n0rF2uSwKCIeoS/tzyLSWUIz3VfU3Lcrdh+tLXvUtpy0oqC1kLPCm
	 NyQEeqZDDnTTCxx41NKOzU0hu3vE4PcscNY02bW3TNM0nfd42rSNW21ey6zZ0sCHCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SODZ2F3V4P3UdW2zschkWWaeXP1GFbf5fTv0glLjFUo=;
	b=4tpjED698GhNgZ34w8iH6/4BSnPylmuyjUI7mYpD6rvYOwMxVe/uvsRnLshbP50AgVFV
	 L8vfo1ZKSmTraWMNFcdTd3UoBcHzrHGdKl7XMXGmWMCKyI+zXmX6ot++GUPcsR6A00OAj
	 HHZGJre7kRnNwB5QH2xh+9O+wThYxqwRgZt3VUbvLyRxJUoaISiVf/pzQ2D17wreGPix5
	 sEK4theY/Vul8MGkUly6HGaFvEJ4s0ri0T5S75jyRYjl4FSQ+5h6nge64e86xjhnaYCrE
	 ylzHR7xhDmLUkdbo6VzdO0tbl+gUpxeGxme75lgNZX0wiz2Nnz74mh/TXehtSKcihgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y715oFbO;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D51C606A333
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D51C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y715oFbO
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so4430359eec.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679164; x=1797283964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SODZ2F3V4P3UdW2zschkWWaeXP1GFbf5fTv0glLjFUo=;
        b=Y715oFbO9nGBkB65B5MXLfhRP4xchtpr9mDtPTKpIJF4VAtJ2lU+Riao0Y51sXxoCL
         DntqYQ4tpHRieylHTSzGMmZaFv0DIl1cVvfMqTxdGnm+AsRyetkEqW/fn4SqJ+6m5EBI
         NFM2UguqWYf2xLs+U7CrMo+2u4wUdp8TC3IP4ePYqXDMBdIBHUIxiCUnpUDe0b9SCt/6
         g29p/VxL0Fa9ekN7wzt6EQLiQrJJzalYtPppZP8EwgYfDoLquJuNLcQboRUHxgoEzRZV
         f9Vd6K+t2//CcBePuWCaFE6BMPH6LNFQc0RpvZeVJaxxUPxRb6aeFLtTOxKoWzJqGZS0
         voIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679164; x=1797283964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SODZ2F3V4P3UdW2zschkWWaeXP1GFbf5fTv0glLjFUo=;
        b=GtPJA+QuPbiczQudMDnlEIM2ApxU0OqZYT81m81EScuxcFl7DlDnCA8DozxTwvMt2q
         Qa6k4v0IPFBMONOkzFFUNgyupy85laTTUm9O9FYwajHDuMUlzTnMCOcJKkpSVNlR9D4I
         1zg5+XaalDU8lq+TJcUyHuexu8hsBg1hG3YHhaYpa7pv/5aKMEBs+ZzcAAWuqXF6lZGq
         P4s0n+rBUmw0RXJsRu0eesleRglFd7ZG8iCvFPYfh5cthnHxim86Ip2F/m8UmjljRYY/
         y5dblSyY0N+Jzd5P0OQeYxsPkdz935vsefbtdg89F3kWLoURQ2qlTy3EN8gf0pCAYyUa
         SkZA==
X-Forwarded-Encrypted: i=1; AL+hErHLtrsPUZROgOuj7Z/AwaufOJzOkUYY9XNkQQ8gTprVYaZXRbrQxemuzf18Tkp2d3Z7SVTQu3TvbwpDXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaCjtV3qrh1EADzeRxCmHrEPbM4J5doVPrc+57MCeQUi6SRzg9
	Cbp1H331D3w2lOdfq9arTHgFWA1MVl1cVydlTCdV2HEMnr1XATSJlNJD+fQnEcwVE7Y=
X-Gm-Gg: AZFdTZcAOHvf56mIzekoWVKEPEwMxhyNfD2mM+/tIdEh14EJU8Jvbsny6PnZNB0OGh5
	HsQV3duBrsUzcnUL2feLe9yZfbipV5McR9+UzNH0LlVUAxvYAhtjwM6tGm6KtTslj1q7w+SpkC4
	oG+zFA/xbg5nm74jhKSIVca0+jZRpU/B+IOnoHdwSlLix7s3hQGZXr+/Ty1pWkeEDx6vMbDZzwB
	zlScxsaSBGZQP+LGgkJGRWb2JU7FzfFWlZSLUdwuabvnZ8GX4Vvevzdlh9sqIecFdiJzSnYvxY1
	jZH1lZp0PlH2eYTOtz7E4PA5qLOWpqTw8hbkvOrYv4Vybi1/ENvUImdekEm56RYEu/gMyIh/NZe
	EIGKcDCVn08SbxoD/5soebeS/zMcBpH3iOnvbqUNJC6CenbqF2KctwjS9Sf7Nqp6w5qDDevE0ra
	R6vO7js4VdZZYS0JlL0eccNXqnUfTazyPB7qKVDKnbLJqRhDgUBhyLKz8S8NC0KEk8ojCm9IxAw
	VeyGv+R2kVdWwz9xm0DSb2BEgo54DjXAiTX0rRwK3Gc6maXAdLTrgopZQivZj3sCtLrXpKAmrXP
	u6osWoc8q3ddW0UKIdMZ23apHU/Lo/sT3t85v5vRp6ziJZ8ZpS61Cjr3JmQ62y+Ao6VOliCZb/I
	izaxFPVYQRfZCVJTGSD5OpPjGnTK2eRYw9i8HhAxzv24JOPAWuznHgVBCozigZ0Xy/s9djg==
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr16000021eec.23.1796679164381;
        Mon, 07 Dec 2026 13:32:44 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:32:40 -0700
Subject: [PATCH 2/6] tty: turn the line discipline read op into a read_iter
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
Message-Id: <20261207-nowait-tty-v1-2-ecbf614149f9@kernel.dk>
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
Cc: Jens Axboe <axboe@kernel.dk>, linux-bluetooth@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
 oe-linux-nfc@lists.linux.dev
X-Mailer: b4 0.15.2

The ldisc read op copies into a 64 byte kernel buffer, with a cookie and
offset so the ldisc can carry a bigger unit of data across the
repeated calls tty_read() makes to fill the user buffer. That was done
to make splice work without a user pointer. An iov_iter does the same
for splice and user reads alike, so pass that in instead. The bounce
loop and the cookie machinery go away from tty_read().

n_tty still needs a kernel buffer. The copy to the iterator can fault,
and it must not do that holding termios_rwsem, or atomic_read_lock for
a read that used to fit in one chunk. n_tty_read() fills a 64 byte
buffer from the read buffer under the locks. If the read wants more
once it's full, the buffer is copied out with termios_rwsem dropped,
and the last chunk is copied after dropping both locks. The cookie
continuation used to hold both locks over those intermediate copies.

With VMIN above 64, a non-canonical read no longer returns after the
first 64 bytes.

n_hdlc copies a whole frame into the iterator or fails with -EOVERFLOW,
as before.

Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: David Heidelberg <david@ixit.cz>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: linux-input@vger.kernel.org
Cc: linux-ppp@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: oe-linux-nfc@lists.linux.dev
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/bluetooth/hci_ldisc.c |   3 +-
 drivers/input/serio/serport.c |   3 +-
 drivers/net/ppp/ppp_async.c   |   4 +-
 drivers/net/ppp/ppp_synctty.c |   3 +-
 drivers/tty/n_gsm.c           |   9 +--
 drivers/tty/n_hdlc.c          |  48 ++++-----------
 drivers/tty/n_null.c          |   4 +-
 drivers/tty/n_tty.c           | 135 +++++++++++++++++++++---------------------
 drivers/tty/tty_io.c          |  67 +--------------------
 include/linux/tty_ldisc.h     |  12 ++--
 net/nfc/nci/uart.c            |   3 +-
 11 files changed, 96 insertions(+), 195 deletions(-)

diff --git a/drivers/bluetooth/hci_ldisc.c b/drivers/bluetooth/hci_ldisc.c
index f16650313b4a..63dd9baeff3d 100644
--- a/drivers/bluetooth/hci_ldisc.c
+++ b/drivers/bluetooth/hci_ldisc.c
@@ -860,8 +860,7 @@ static int hci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
  * We don't provide read/write/poll interface for user space.
  */
 static ssize_t hci_uart_tty_read(struct tty_struct *tty, struct kiocb *iocb,
-				 u8 *buf, size_t nr, void **cookie,
-				 unsigned long offset)
+				 struct iov_iter *to)
 {
 	return 0;
 }
diff --git a/drivers/input/serio/serport.c b/drivers/input/serio/serport.c
index 9ed445dec1e0..4a82dbc27444 100644
--- a/drivers/input/serio/serport.c
+++ b/drivers/input/serio/serport.c
@@ -150,8 +150,7 @@ static void serport_ldisc_receive(struct tty_struct *tty, const u8 *cp,
  */
 
 static ssize_t serport_ldisc_read(struct tty_struct *tty, struct kiocb *iocb,
-				  u8 *kbuf, size_t nr, void **cookie,
-				  unsigned long offset)
+				  struct iov_iter *to)
 {
 	struct serport *serport = tty->disc_data;
 	struct serio *serio;
diff --git a/drivers/net/ppp/ppp_async.c b/drivers/net/ppp/ppp_async.c
index 45a0aaeb3404..6619a4f31b7f 100644
--- a/drivers/net/ppp/ppp_async.c
+++ b/drivers/net/ppp/ppp_async.c
@@ -192,8 +192,8 @@ ppp_asynctty_close(struct tty_struct *tty)
  * Pppd reads and writes packets via /dev/ppp instead.
  */
 static ssize_t
-ppp_asynctty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-		  size_t count, void **cookie, unsigned long offset)
+ppp_asynctty_read(struct tty_struct *tty, struct kiocb *iocb,
+		  struct iov_iter *to)
 {
 	return -EAGAIN;
 }
diff --git a/drivers/net/ppp/ppp_synctty.c b/drivers/net/ppp/ppp_synctty.c
index 42088aae85cd..48d89df1016b 100644
--- a/drivers/net/ppp/ppp_synctty.c
+++ b/drivers/net/ppp/ppp_synctty.c
@@ -188,8 +188,7 @@ ppp_sync_close(struct tty_struct *tty)
  * Pppd reads and writes packets via /dev/ppp instead.
  */
 static ssize_t
-ppp_sync_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf, size_t count,
-	      void **cookie, unsigned long offset)
+ppp_sync_read(struct tty_struct *tty, struct kiocb *iocb, struct iov_iter *to)
 {
 	return -EAGAIN;
 }
diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
index 45d10857c3d1..babd9dfb861b 100644
--- a/drivers/tty/n_gsm.c
+++ b/drivers/tty/n_gsm.c
@@ -3733,10 +3733,7 @@ static void gsmld_write_wakeup(struct tty_struct *tty)
  *	gsmld_read		-	read function for tty
  *	@tty: tty device
  *	@iocb: the read's kiocb
- *	@buf: userspace buffer pointer
- *	@nr: size of I/O
- *	@cookie: unused
- *	@offset: unused
+ *	@to: destination
  *
  *	Perform reads for the line discipline. We are guaranteed that the
  *	line discipline will not be closed under us but we may get multiple
@@ -3746,8 +3743,8 @@ static void gsmld_write_wakeup(struct tty_struct *tty)
  *	This code must be sure never to sleep through a hangup.
  */
 
-static ssize_t gsmld_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-			  size_t nr, void **cookie, unsigned long offset)
+static ssize_t gsmld_read(struct tty_struct *tty, struct kiocb *iocb,
+			  struct iov_iter *to)
 {
 	return -EOPNOTSUPP;
 }
diff --git a/drivers/tty/n_hdlc.c b/drivers/tty/n_hdlc.c
index ada7ce329929..ff146a121fdc 100644
--- a/drivers/tty/n_hdlc.c
+++ b/drivers/tty/n_hdlc.c
@@ -406,28 +406,19 @@ static void n_hdlc_tty_receive(struct tty_struct *tty, const u8 *data,
 /**
  * n_hdlc_tty_read - Called to retrieve one frame of data (if available)
  * @tty: pointer to tty instance data
- * @file: pointer to open file object
- * @kbuf: pointer to returned data buffer
- * @nr: size of returned data buffer
- * @cookie: stored rbuf from previous run
- * @offset: offset into the data buffer
+ * @iocb: the read's kiocb
+ * @to: destination
  *
  * Returns the number of bytes returned or error code.
  */
 static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct kiocb *iocb,
-			       u8 *kbuf, size_t nr, void **cookie,
-			       unsigned long offset)
+			       struct iov_iter *to)
 {
 	struct n_hdlc *n_hdlc = tty->disc_data;
 	int ret = 0;
-	struct n_hdlc_buf *rbuf;
+	struct n_hdlc_buf *rbuf = NULL;
 	DECLARE_WAITQUEUE(wait, current);
 
-	/* Is this a repeated call for an rbuf we already found earlier? */
-	rbuf = *cookie;
-	if (rbuf)
-		goto have_rbuf;
-
 	add_wait_queue(&tty->read_wait, &wait);
 
 	for (;;) {
@@ -463,31 +454,14 @@ static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 
 	if (!rbuf)
 		return ret;
-	*cookie = rbuf;
 
-have_rbuf:
-	/* Have we used it up entirely? */
-	if (offset >= rbuf->count)
-		goto done_with_rbuf;
-
-	/* More data to go, but can't copy any more? EOVERFLOW */
-	ret = -EOVERFLOW;
-	if (!nr)
-		goto done_with_rbuf;
-
-	/* Copy as much data as possible */
-	ret = rbuf->count - offset;
-	if (ret > nr)
-		ret = nr;
-	memcpy(kbuf, rbuf->buf+offset, ret);
-	offset += ret;
-
-	/* If we still have data left, we leave the rbuf in the cookie */
-	if (offset < rbuf->count)
-		return ret;
-
-done_with_rbuf:
-	*cookie = NULL;
+	/* A frame that doesn't fit is dropped, EOVERFLOW */
+	if (rbuf->count > iov_iter_count(to))
+		ret = -EOVERFLOW;
+	else if (copy_to_iter(rbuf->buf, rbuf->count, to) != rbuf->count)
+		ret = -EFAULT;
+	else
+		ret = rbuf->count;
 
 	if (n_hdlc->rx_free_buf_list.count > DEFAULT_RX_BUF_COUNT)
 		kfree(rbuf);
diff --git a/drivers/tty/n_null.c b/drivers/tty/n_null.c
index 887ad9e3ef6b..3bcab4056e86 100644
--- a/drivers/tty/n_null.c
+++ b/drivers/tty/n_null.c
@@ -10,8 +10,8 @@
  *  Copyright (C) Intel 2017
  */
 
-static ssize_t n_null_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-			   size_t nr, void **cookie, unsigned long offset)
+static ssize_t n_null_read(struct tty_struct *tty, struct kiocb *iocb,
+			   struct iov_iter *to)
 {
 	return -EOPNOTSUPP;
 }
diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index 0279ad5f0db9..dadce16e16b5 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -46,6 +46,7 @@
 #include <linux/tty.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 #include <linux/vmalloc.h>
 
 #include "tty.h"
@@ -2102,40 +2103,6 @@ static int job_control(struct tty_struct *tty, struct kiocb *iocb)
 	return __tty_check_change(tty, SIGTTIN);
 }
 
-/*
- * We still hold the atomic_read_lock and the termios_rwsem, and can just
- * continue to copy data.
- */
-static ssize_t n_tty_continue_cookie(struct tty_struct *tty, u8 *kbuf,
-				   size_t nr, void **cookie)
-{
-	struct n_tty_data *ldata = tty->disc_data;
-	u8 *kb = kbuf;
-
-	if (ldata->icanon && !L_EXTPROC(tty)) {
-		/*
-		 * If we have filled the user buffer, see if we should skip an
-		 * EOF character before releasing the lock and returning done.
-		 */
-		if (!nr)
-			canon_skip_eof(ldata);
-		else if (canon_copy_from_read_buf(tty, &kb, &nr))
-			return kb - kbuf;
-	} else {
-		if (copy_from_read_buf(tty, &kb, &nr))
-			return kb - kbuf;
-	}
-
-	/* No more data - release locks and stop retries */
-	n_tty_kick_worker(tty);
-	n_tty_check_unthrottle(tty);
-	up_read(&tty->termios_rwsem);
-	mutex_unlock(&ldata->atomic_read_lock);
-	*cookie = NULL;
-
-	return kb - kbuf;
-}
-
 static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
 				struct wait_queue_entry *wait, long *timeout)
 {
@@ -2166,11 +2133,8 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
 /**
  * n_tty_read		-	read function for tty
  * @tty: tty device
- * @file: file object
- * @kbuf: kernelspace buffer pointer
- * @nr: size of I/O
- * @cookie: if non-%NULL, this is a continuation read
- * @offset: where to continue reading from (unused in n_tty)
+ * @iocb: the read's kiocb
+ * @to: destination
  *
  * Perform reads for the line discipline. We are guaranteed that the line
  * discipline will not be closed under us but we may get multiple parallel
@@ -2179,15 +2143,22 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
  *
  * This code must be sure never to sleep through a hangup.
  *
+ * Data is taken out of the read buffer into a small kernel buffer. The copy
+ * to @to can fault, so it's never done with termios_rwsem held, and the last
+ * chunk is copied after dropping atomic_read_lock too.
+ *
  * Locking: n_tty_read()/consumer path:
  *	claims non-exclusive termios_rwsem;
  *	publishes read_tail
  */
-static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
-			  size_t nr, void **cookie, unsigned long offset)
+static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
+			  struct iov_iter *to)
 {
 	struct n_tty_data *ldata = tty->disc_data;
-	u8 *kb = kbuf;
+	size_t count = iov_iter_count(to);
+	u8 kbuf[64], *kb = kbuf;
+	size_t nr = min(count, sizeof(kbuf));
+	size_t copied = 0;
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	int minimum, time;
 	ssize_t retval;
@@ -2195,10 +2166,6 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
 	bool packet;
 	size_t old_tail;
 
-	/* Is this a continuation of a read started earlier? */
-	if (*cookie)
-		return n_tty_continue_cookie(tty, kbuf, nr, cookie);
-
 	retval = job_control(tty, iocb);
 	if (retval < 0)
 		return retval;
@@ -2232,11 +2199,34 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
 	old_tail = ldata->read_tail;
 
 	add_wait_queue(&tty->read_wait, &wait);
-	while (nr) {
+	for (;;) {
+		if (!nr) {
+			size_t n = kb - kbuf, c;
+
+			if (copied + n == count)
+				break;
+
+			/*
+			 * The kernel buffer is full but the read isn't, hand
+			 * it over first. atomic_read_lock stays held, so the
+			 * read still returns contiguous data.
+			 */
+			up_read(&tty->termios_rwsem);
+			c = copy_to_iter(kbuf, n, to);
+			down_read(&tty->termios_rwsem);
+			copied += c;
+			kb = kbuf;
+			if (c != n) {
+				retval = -EFAULT;
+				break;
+			}
+			nr = min(count - copied, sizeof(kbuf));
+		}
+
 		/* First test for status change. */
 		if (packet && tty->link->ctrl.pktstatus) {
 			u8 cs;
-			if (kb != kbuf)
+			if (copied || kb != kbuf)
 				break;
 			scoped_guard(spinlock_irq, &tty->link->ctrl.lock) {
 				cs = tty->link->ctrl.pktstatus;
@@ -2263,26 +2253,36 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
 		}
 
 		if (ldata->icanon && !L_EXTPROC(tty)) {
-			if (canon_copy_from_read_buf(tty, &kb, &nr))
-				goto more_to_be_read;
+			if (canon_copy_from_read_buf(tty, &kb, &nr)) {
+				/*
+				 * The read filled up mid-line. If the line
+				 * was pushed with EOF, eat it here so the next
+				 * read doesn't return 0.
+				 */
+				if (copied + (kb - kbuf) == count)
+					canon_skip_eof(ldata);
+				continue;
+			}
 		} else {
 			/* Deal with packet mode. */
-			if (packet && kb == kbuf) {
+			if (packet && !copied && kb == kbuf) {
 				*kb++ = TIOCPKT_DATA;
 				nr--;
 			}
 
-			if (copy_from_read_buf(tty, &kb, &nr) && kb - kbuf >= minimum)
-				goto more_to_be_read;
+			if (copy_from_read_buf(tty, &kb, &nr) &&
+			    copied + (kb - kbuf) >= minimum)
+				continue;
 		}
 
 		n_tty_check_unthrottle(tty);
 
-		if (kb - kbuf >= minimum)
+		if (copied + (kb - kbuf) >= minimum)
 			break;
 		if (time)
 			timeout = time;
 	}
+
 	if (old_tail != ldata->read_tail) {
 		/*
 		 * Make sure no_room is not read in n_tty_kick_worker()
@@ -2296,22 +2296,21 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
 	remove_wait_queue(&tty->read_wait, &wait);
 	mutex_unlock(&ldata->atomic_read_lock);
 
-	if (kb - kbuf)
-		retval = kb - kbuf;
+	if (kb != kbuf) {
+		size_t n = kb - kbuf, c;
+
+		c = copy_to_iter(kbuf, n, to);
+		copied += c;
+		if (c != n)
+			retval = -EFAULT;
+	}
+	/* The kernel buffer may have held a password */
+	memzero_explicit(kbuf, sizeof(kbuf));
+
+	if (copied)
+		retval = copied;
 
 	return retval;
-more_to_be_read:
-	/*
-	 * There is more to be had and we have nothing more to wait for, so
-	 * let's mark us for retries.
-	 *
-	 * NOTE! We return here with both the termios_sem and atomic_read_lock
-	 * still held, the retries will release them when done.
-	 */
-	remove_wait_queue(&tty->read_wait, &wait);
-	*cookie = cookie;
-
-	return kb - kbuf;
 }
 
 /**
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 891402a0834c..68786aad537e 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -823,71 +823,6 @@ static void tty_update_time(struct tty_struct *tty, bool mtime)
 	}
 }
 
-/*
- * Iterate on the ldisc ->read() function until we've gotten all
- * the data the ldisc has for us.
- *
- * The "cookie" is something that the ldisc read function can fill
- * in to let us know that there is more data to be had.
- *
- * We promise to continue to call the ldisc until it stops returning
- * data or clears the cookie. The cookie may be something that the
- * ldisc maintains state for and needs to free.
- */
-static ssize_t iterate_tty_read(struct tty_ldisc *ld, struct tty_struct *tty,
-				struct kiocb *iocb, struct iov_iter *to)
-{
-	void *cookie = NULL;
-	unsigned long offset = 0;
-	ssize_t retval = 0;
-	size_t copied, count = iov_iter_count(to);
-	u8 kernel_buf[64];
-
-	do {
-		ssize_t size = min(count, sizeof(kernel_buf));
-
-		size = ld->ops->read(tty, iocb, kernel_buf, size, &cookie, offset);
-		if (!size)
-			break;
-
-		if (size < 0) {
-			/* Did we have an earlier error (ie -EFAULT)? */
-			if (retval)
-				break;
-			retval = size;
-
-			/*
-			 * -EOVERFLOW means we didn't have enough space
-			 * for a whole packet, and we shouldn't return
-			 * a partial result.
-			 */
-			if (retval == -EOVERFLOW)
-				offset = 0;
-			break;
-		}
-
-		copied = copy_to_iter(kernel_buf, size, to);
-		offset += copied;
-		count -= copied;
-
-		/*
-		 * If the user copy failed, we still need to do another ->read()
-		 * call if we had a cookie to let the ldisc clear up.
-		 *
-		 * But make sure size is zeroed.
-		 */
-		if (unlikely(copied != size)) {
-			count = 0;
-			retval = -EFAULT;
-		}
-	} while (cookie);
-
-	/* We always clear tty buffer in case they contained passwords */
-	memzero_explicit(kernel_buf, sizeof(kernel_buf));
-	return offset ? offset : retval;
-}
-
-
 /**
  * tty_read - read method for tty device files
  * @iocb: kernel I/O control block
@@ -921,7 +856,7 @@ static ssize_t tty_read(struct kiocb *iocb, struct iov_iter *to)
 		return hung_up_tty_read(iocb, to);
 	ret = -EIO;
 	if (ld->ops->read)
-		ret = iterate_tty_read(ld, tty, iocb, to);
+		ret = ld->ops->read(tty, iocb, to);
 	tty_ldisc_deref(ld);
 
 	if (ret > 0)
diff --git a/include/linux/tty_ldisc.h b/include/linux/tty_ldisc.h
index b037d2a4ed8e..d5ac320556d0 100644
--- a/include/linux/tty_ldisc.h
+++ b/include/linux/tty_ldisc.h
@@ -89,12 +89,12 @@ int ldsem_down_write_nested(struct ld_semaphore *sem, int subclass,
  *
  *	Optional.
  *
- * @read: [TTY] ``ssize_t ()(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
- *		size_t nr, void **cookie, unsigned long offset)``
+ * @read: [TTY] ``ssize_t ()(struct tty_struct *tty, struct kiocb *iocb,
+ *		struct iov_iter *to)``
  *
  *	This function is called when the user requests to read from the @tty.
- *	The line discipline will return whatever characters it has buffered up
- *	for the user. If this function is not defined, the user will receive
+ *	The line discipline copies whatever characters it has buffered up
+ *	into @to. If this function is not defined, the user will receive
  *	an %EIO error. Multiple read calls may occur in parallel and the ldisc
  *	must deal with serialization issues.
  *
@@ -237,8 +237,8 @@ struct tty_ldisc_ops {
 	int	(*open)(struct tty_struct *tty);
 	void	(*close)(struct tty_struct *tty);
 	void	(*flush_buffer)(struct tty_struct *tty);
-	ssize_t	(*read)(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-			size_t nr, void **cookie, unsigned long offset);
+	ssize_t	(*read)(struct tty_struct *tty, struct kiocb *iocb,
+			struct iov_iter *to);
 	ssize_t	(*write)(struct tty_struct *tty, struct kiocb *iocb,
 			 const u8 *buf, size_t nr);
 	int	(*ioctl)(struct tty_struct *tty, unsigned int cmd,
diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index 1a74303522c5..1cbfc437fcdd 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -345,8 +345,7 @@ static int nci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
 
 /* We don't provide read/write/poll interface for user space. */
 static ssize_t nci_uart_tty_read(struct tty_struct *tty, struct kiocb *iocb,
-				 u8 *buf, size_t nr, void **cookie,
-				 unsigned long offset)
+				 struct iov_iter *to)
 {
 	return 0;
 }

-- 
2.55.0

