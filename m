Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841349;
	b=ygkrUpDNF6a34mI9P0FpjCOxMAwH3vqS41R0Y2FVtdr959CCnh6P45duqWAuMXz9vB86
	 0cPeZdkhcImQM5OMhX2lAkpU9/XoJ1PyKVZOyviwZtVRpT0B6vMklzAfnq2oLCntxoClN
	 YUDVJ6pHebP/W/xrBUktAgIeXoE6RXr/CR9yh45IIXyMbH9A+2yerWz1HOR4yjSzj3VGo
	 iAxrg6RICAm3b9Kj3nKvY5uTIJ5E3yyBlRVEdqZWJXV8yPDt70kkgfxxvDqHE5DZplZ3Q
	 K0dXjZMwnGHsU5NkqmyapAM1u5M2A993ocY2iUfrfwlAA4KwCJSvRHsGwb2js7zAkig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zhfn5+CWdnN+NHxLhSMrIZ1t6+452xRZ6hVpCgQH2Kw=;
	b=gGTNcP19knRla3zHoQzZs0879//7wSALxPbt28A2TOzlJEbBRiKXW3Itg4cujnZjB/5U
	 rqEGbkJO26QVs/Q12RGGxZtmWk6SKJAu87CQhAgpVh8r81MXq1ry49yvKe+u9WxjrPsep
	 p/ZVCk2vJWIA0BMugFEqyjM/km4Jy05NL9609IO7IDa+y6/KrLAaOCxa5HvgZ+vY+JwK3
	 AnhT365g6eKKRgvrC451wWCgAtwBDIVg0tXw+Y/jvVn2mTsjAFLJBwfuf5JhSEYsXW6kF
	 cAtHbygzS3s442XcAbcqYyp3SromIFxGVMGft5LeYsEn2Qam+5qH1t2y+3WoUkPyX+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=U1cfdVOu;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8369606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8369606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=U1cfdVOu
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ad099391dso553745eaf.3
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841347; x=1797446147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zhfn5+CWdnN+NHxLhSMrIZ1t6+452xRZ6hVpCgQH2Kw=;
        b=U1cfdVOunsSTf7iar4Ec1U83ZoOJYo9EDbSujNrx2tgQNG9vyiStvJp38+ySfGFM4A
         0bm3f/WgrL5FCwlHt+eTcrGQX4S0NFxEIw9Hu6ytwmxEV1HRF998viinFvC3MHaI8kK0
         QWX5o/I35A6Pdo+oTybTW311iC+KHosQxEox8TOcdm0xRA+9DicOEO9sNvdddECtMvgD
         QbvDfQ1mI9vxCiO4+QnQY4GznaO4EA5WLIVi0HGgIKO91Z/8E9zboM5esmv26fzmDN2e
         aMCABtnOX7IbnAuY0cnGIAJHUS815DODbrC+Q+vbVOZz21/fPBorWdvy6y9NGUiwx9G3
         nrPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841347; x=1797446147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhfn5+CWdnN+NHxLhSMrIZ1t6+452xRZ6hVpCgQH2Kw=;
        b=bxiPa2w1nd/1RhYD3e5bthgKNRCYU9Qi1ntq0pVBZBlH1DRiWxElUqLlCzU4bDnTPm
         vDc6VdTUSAxxETtsGV6SfVYdHmrkhcrIjTKfFfCbKmM6XA2ScCSbk0JOx0H2oiLItKb7
         BH5IPV31FQPwSdpgTx/RT+KPKhqVEb+Vr8ouaBDNpCLeBxOENCYkxY0ooKpmkidGiDXy
         BcShgyVbr4edGXaWOFy93U22cN+Lx3FEEthLcPFjCcxH3ODqj88j9tv7w2fID/YpakJr
         Q/HLItIFthZrjJzcceKEAMjX539GfVC1jHxMl75vh2QO6MH3ugQQwVfdvMo69fEFC3jQ
         RmUw==
X-Forwarded-Encrypted: i=1; AL+hErE/2qGGlrhOtQyqiGkfa9pkMiFvy3wcFrpv13g+D7vn8U12/2JIENf96MK+ktyWMMHZk3uxVvW9UU2ssA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+h34NzLpi4F7hpvjKF9xW3itWs9LWQYay8J085SaZYk/v6gran
	/v0eXjMw8AiRPmztRzTZcs6unB5pMEoJQjlfE5XNXnUCCN/R6Ee7UQ+0LvriWsTblkg=
X-Gm-Gg: AZFdTZcsTknLN8rGd25gkcxiOT0GzHVgdlEZszvscEPcp8B3OjM6Zhfwb4TkHahPkLc
	H4Ja+S7l6HKGaFmjr/bQIidvEvmXE9cB1kPBEPEoj6GNNvEG9+mdnAk5kukTAgRptmMciIAw5Gt
	fcVCtiMKLQQHebVHwMCYHdwoL4QN/JK2Xtk22i3EUzJExU6Kc6jR9KRjq4B9C5/hM+AXSxHRrM1
	VLUXlXngNDt1OtvjbIP41wIalH/zcgEUctmQn6xC2PVPyORRSxrYXEXZnvgYpnpK1+JDgZWTZx7
	d6RZPYY/BQ4CZIO+bRt/sPGdKZEyONmm2m9R/BLd9CvkqX0sq2nWVbOMYRmPp8MO0uHJIb9dRjm
	VSN0+5U47GlQ9zk9pMVg9e2MK4NO/mYdKCsmf/Qj3JZ+hT9zab19UPELtrvAcBSwBirgTTlUkeu
	TmEtXSoYbvUAbrsHMT3W3456uTeQAEgGy+FEa0V2DGLr24a0WntG8QRPe4yVpqo6DQdYf0A5tvq
	HnVv2eKZ17tmKVyh+NTn3hxCSunCGAs2sap/+x2B3LnW/oUDS8TgRRhqPw6ClT36rtMCcR0cH+1
	FedbZw1X4Xd8fdFIZvCrYH79s7DswCsMrcILx8yzAxocnqmCEoREuMR8KvqBunDtT/lahmFnc3o
	TFoE45rQrCZMEHhVi3LojkMk5Y0iVBOGsYaz5Vjn2QxM36G4=
X-Received: by 2002:a05:6820:1ca4:b0:716:cf08:d22c with SMTP id 006d021491bc7-71c29c76435mr2787906eaf.69.1796841347531;
        Wed, 09 Dec 2026 10:35:47 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac8fb7fsm2946818eaf.7.2026.12.09.10.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:45 -0700
Subject: [PATCH v2 2/2] HID: hidraw: convert read to read_iter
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
Message-Id: <20261209-nowait-hid-v2-2-6e2d6e83abfb@kernel.dk>
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
In-Reply-To: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

hidraw reads go through ->read, which can't be told about IOCB_NOWAIT,
so io_uring has to hand them to io-wq. Convert read to read_iter, treat
IOCB_NOWAIT like O_NONBLOCK when waiting for a report, and set
FMODE_NOWAIT on open. The nonblocking check is done before the signal
check, as a pending signal shouldn't fail a read that doesn't wait.

A report is returned per read(), and per segment for readv() as the VFS
calls ->read once per segment. Do the same for read_iter.

Writes send the report to the device synchronously and can't be done
without waiting, so they stay a ->write. io_uring then hands them to
io-wq, and RWF_NOWAIT isn't supported for them.

Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/hidraw.c | 51 +++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 9129fabed181..7af4ea8af1a3 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -29,6 +29,7 @@
 #include <linux/string.h>
 
 #include <linux/hidraw.h>
+#include <linux/uio.h>
 
 static int hidraw_major;
 static struct cdev hidraw_cdev;
@@ -43,9 +44,13 @@ static inline bool hidraw_is_revoked(struct hidraw_list *list)
 	return list->revoked;
 }
 
-static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count, loff_t *ppos)
+static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct hidraw_list *list = file->private_data;
+	bool nonblock = file->f_flags & O_NONBLOCK ||
+			iocb->ki_flags & IOCB_NOWAIT;
+	size_t count = iov_iter_count(to);
 	int ret = 0, len;
 	DECLARE_WAITQUEUE(wait, current);
 
@@ -55,6 +60,11 @@ static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count,
 	mutex_lock(&list->read_mutex);
 
 	while (ret == 0) {
+		/* nothing to wait for, so no signal check either */
+		if (list->head == list->tail && nonblock) {
+			ret = list->hidraw->exist ? -EAGAIN : -EIO;
+			goto out;
+		}
 		if (list->head == list->tail) {
 			add_wait_queue(&list->hidraw->wait, &wait);
 			set_current_state(TASK_INTERRUPTIBLE);
@@ -68,11 +78,6 @@ static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count,
 					ret = -EIO;
 					break;
 				}
-				if (file->f_flags & O_NONBLOCK) {
-					ret = -EAGAIN;
-					break;
-				}
-
 				/* allow O_NONBLOCK to work well from other threads */
 				mutex_unlock(&list->read_mutex);
 				schedule();
@@ -91,7 +96,7 @@ static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count,
 			count : list->buffer[list->tail].len;
 
 		if (list->buffer[list->tail].value) {
-			if (copy_to_user(buffer, list->buffer[list->tail].value, len)) {
+			if (copy_to_iter(list->buffer[list->tail].value, len, to) != len) {
 				ret = -EFAULT;
 				goto out;
 			}
@@ -107,6 +112,35 @@ static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count,
 	return ret;
 }
 
+/*
+ * One report is returned per read(), and per segment for readv() as the VFS
+ * calls ->read() once per segment. Do the same here.
+ */
+static ssize_t hidraw_read(struct kiocb *iocb, struct iov_iter *to)
+{
+	ssize_t ret = 0;
+
+	do {
+		size_t len = iov_iter_single_seg_count(to);
+		struct iov_iter seg = *to;
+		ssize_t nr;
+
+		iov_iter_truncate(&seg, len);
+		nr = hidraw_read_report(iocb, &seg);
+		if (nr < 0) {
+			if (!ret)
+				ret = nr;
+			break;
+		}
+		ret += nr;
+		iov_iter_advance(to, nr);
+		if (nr != len)
+			break;
+	} while (iov_iter_count(to));
+
+	return ret;
+}
+
 /*
  * The first byte of the report buffer is expected to be a report number.
  */
@@ -319,6 +353,7 @@ static int hidraw_open(struct inode *inode, struct file *file)
 	list_add_tail(&list->node, &hidraw_table[minor]->list);
 	spin_unlock_irqrestore(&hidraw_table[minor]->list_lock, flags);
 	file->private_data = list;
+	file->f_mode |= FMODE_NOWAIT;
 out_unlock:
 	up_write(&minors_rwsem);
 out:
@@ -556,7 +591,7 @@ static long hidraw_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static const struct file_operations hidraw_ops = {
 	.owner =        THIS_MODULE,
-	.read =         hidraw_read,
+	.read_iter =    hidraw_read,
 	.write =        hidraw_write,
 	.poll =         hidraw_poll,
 	.open =         hidraw_open,

-- 
2.55.0

