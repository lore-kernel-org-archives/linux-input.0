Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292826;
	b=Osn2I9eJquTbR5F0hXS6Rr/SDpraTaKAHpAEe30SqCgYEB5k1AB4T2fGJJEhRwbmZ/tf
	 qwsZwISuGN3ZFG3zLs7b7RItr9l+sDVdT9hzd31xB8kESHeunPeij0roHLtFE5qYiaM5K
	 Hwp3m46k83Aewv1/HeQjJ/HWyYJIDhjEMDIyYXncRmbhGT6uVsKd0O3+jyhs1DUsx1AAa
	 i6Vdz6RnQMemLZ1rJKTDUlokWPGVArex4c+CES4PpSUlO3pCRSQ1ZxjdAdL9dVuubTxW0
	 kJY90MARFxrWt58XKoWOFC/sHP03kB3tps328bQs5l8vZPndPffhBudOFmbPtzJa6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kbf4QsfGxKmlHkDIFcCqOvSl8L/1mWwrug+I9XLUr4s=;
	b=RlhNYnqlK+UOoKW+krWbDclbpBIGfcicxLd9qqrN8qd+yMciZYoaq+EJ/5Afv2HVW8xI
	 MpWwXNn9PWno1T/DXKrS78sHVbwSTTip/EIVhfB3bZQdnKof6V30IVACP3h7BuNnowd9o
	 J1wPUdw3lu9moTRM5OYT7cdEIwqAhngPNoiC6BRb1bVJ/KHdW3NdNgzu1aMbzUk9RxAlj
	 bV3ce7Hw6ldN4Sn/a5mpoFc+Nk/vK/5hR0oAdhBX4+XStUN3VnHO6mPPOo7oEOQUwGAjf
	 s8F6ENC0G/QOr+40MWiRM11tBHtwyE1KYOhRv/UmmbjH7gHy4fM8iqBMQZbURtfXGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=j3PsZgay;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2DF606A329
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=j3PsZgay
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso239024eec.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 16:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292825; x=1797897625; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kbf4QsfGxKmlHkDIFcCqOvSl8L/1mWwrug+I9XLUr4s=;
        b=j3PsZgayNp4tq/+wJipxgxeLZpFCRX2k3u8wd2TCJbu4VYywgI182rKCFqh73a2Lit
         f6XqMd8+ZxqmOK4/D//W32QR0omDEQQChCgeyQDUnZX5xxDDK+JEb6+nkXfPgpEAggNj
         6S4EK+ZlNaoPnD8kLLqn41ggF+U1pyArw5Jeep6XNeC5Zei1wvlyLahiEgCzweHnJHQP
         WiGmuXeW0UddTYbOWbwDrQiXM6V+QLdzIzkc8sDY+L0cKsvd4w4mCeOYasLv2ToOOs3q
         ykmOm09puwQOIJK7YTcaxCsxJDNDVFAbObY1iY+qjB7sZEqLKtekQivo82y7XPElGoC4
         ha1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292825; x=1797897625;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbf4QsfGxKmlHkDIFcCqOvSl8L/1mWwrug+I9XLUr4s=;
        b=NVv0EMUcqoAFfWEu1IM4EzyUgXpG8jJ/8+YKb7RCWHjRphOUULHlP5HY7Ych9XhwKS
         YuumKMx3LEMWrJhmv3Cu92QZoCwtwTJ4zSaBKWSkqfLIbeGrAEvbPCcGLzBP3l0ihFI0
         pZZRaf8Q0bmMLkd0/Ku+oGIMbBPEWDOR2AOn5QV/NVxK13wUwT1B5uXVNeIUCv1bck++
         LV2r8MIYi8RbdEGXKPcU+sYG2+UDBeLm+W0hovuLFP6Hnf1DTrGqWmRr27Rc4K5vJsbM
         tHJ0GtWMdmQNExsJbE+r+fJO7Te623cJBCEFvaZaGJpzzYAjCwM2w16/pKC0OwTfeeEF
         CH/w==
X-Forwarded-Encrypted: i=1; AL+hErHl1LSqK733Zdp5HRKJFYnxW/N6uFEVU5nvl58EP+YxbWXcx+VtCbquSwdkzF2Z3EZawvTzJfw9Z6tV4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEd0rFe+pZLmaOnnIw0hbj58wQiVt+AI6JC1lmUFsUzcYihIa+B
	74WS2sYlfWTbnsmk0T4PhkDHRY2VQio5b84p30q9C1FEQp2qqQEuJIMcgToh7YauVvW1zbzqoI+
	rsJ0B8vc=
X-Gm-Gg: AZFdTZcCB2fw0qZbT+tnpLwe/9Dwp/KgU2pPHgPr7EwKYRDQRSsFw6IgC6UMcQ5l+bn
	qBkcFgsqAcctyfxK9+79r2PSwjKQJPH+82UePlougJeNjGra7WopbDw22otT1GBeAV/hBB+YXmm
	k+Ib/AwnsTPfHuQ1HraZBlERiz2qsjmUaila1vUdJCBiCf+spIpyEasB92BcZCsrlHZ+86x0wIB
	ZEex0BEV8TM+lGAA5JoTDTpI/+OSxK8PTx1BNixJAeCybfZw0FMrIbxYSBSaypC3cD94HG6M4Xe
	rQyON5HAUINweuyAopAr4FJyj7OiMqL/TOQD9OE9hvmqCZRvNdFkYSIZ+VekXKyfwRWwPMeCowJ
	YcYaLE+DpUemr4/vBgngZikvtNjF4cKyGTi46D2kG1L0JPc3VUiz9gtIJX193bnRAChIuCCixig
	gxpltvZkL9Me3H3OZJb1ncK3W2stMpnYJBCvxo5e37l5VJThO73HPPQqS4P4q6ykmUN9KVLEETh
	IThmxoanN/A9KLSo6fDLjriO/7Pqw7/DRx4+BsuOInwzb/TIjkd6lrq1ZHyBQYS/jT+w3XqXvbG
	+q1/Qt8ieNujQpA4qmzccd8VO6ZaCHtgDn+eGU29sV8pGsmBQsau7hxsoNKSdtqxMmEfSQqTNiv
	+CVnbTWfOHyiNtK8RW/K4heJFQbq/Cb94EuXJmxN0smQ3tE7Pag==
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a40ba9b08mr431391eec.30.1797292825296;
        Mon, 14 Dec 2026 16:00:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a025f0sm398597eec.15.2026.12.14.16.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 17:00:23 -0700
Subject: [PATCH v3 1/2] Input: evdev - convert read and write to iter based
 ops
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
Message-Id: <20261214-nowait-input-v3-1-59d4ea364f22@kernel.dk>
References: <20261214-nowait-input-v3-0-59d4ea364f22@kernel.dk>
In-Reply-To: <20261214-nowait-input-v3-0-59d4ea364f22@kernel.dk>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

evdev reads and writes go through ->read and ->write, which can't be
told about IOCB_NOWAIT, so io_uring has to hand them to io-wq for a
blocking event device. Add input_event_from_iter() and
input_event_to_iter(), convert evdev to read_iter and write_iter, treat
IOCB_NOWAIT like O_NONBLOCK when waiting for events, and set
FMODE_NOWAIT on open.

Writes take evdev->mutex, which grab and ungrab hold over a grace
period. Don't wait for it for IOCB_NOWAIT, return -EAGAIN instead.

Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/input/evdev.c        | 41 ++++++++++++++++----------
 drivers/input/input-compat.c | 70 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/input/input-compat.h |  6 ++++
 3 files changed, 102 insertions(+), 15 deletions(-)

diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
index 8bfaaa45e0b9..20fbdff9dbbe 100644
--- a/drivers/input/evdev.c
+++ b/drivers/input/evdev.c
@@ -15,6 +15,7 @@
 #include <linux/poll.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/uio.h>
 #include <linux/vmalloc.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -486,6 +487,7 @@ static int evdev_open(struct inode *inode, struct file *file)
 
 	file->private_data = client;
 	stream_open(inode, file);
+	file->f_mode |= FMODE_NOWAIT;
 
 	return 0;
 
@@ -495,11 +497,11 @@ static int evdev_open(struct inode *inode, struct file *file)
 	return error;
 }
 
-static ssize_t evdev_write(struct file *file, const char __user *buffer,
-			   size_t count, loff_t *ppos)
+static ssize_t evdev_write(struct kiocb *iocb, struct iov_iter *from)
 {
-	struct evdev_client *client = file->private_data;
+	struct evdev_client *client = iocb->ki_filp->private_data;
 	struct evdev *evdev = client->evdev;
+	size_t count = iov_iter_count(from);
 	struct input_event event;
 	int retval = 0;
 
@@ -513,9 +515,15 @@ static ssize_t evdev_write(struct file *file, const char __user *buffer,
 	if (count != 0 && count < input_event_size())
 		return -EINVAL;
 
-	retval = mutex_lock_interruptible(&evdev->mutex);
-	if (retval)
-		return retval;
+	/* grab and ungrab hold the mutex over a grace period */
+	if (iocb->ki_flags & IOCB_NOWAIT) {
+		if (!mutex_trylock(&evdev->mutex))
+			return -EAGAIN;
+	} else {
+		retval = mutex_lock_interruptible(&evdev->mutex);
+		if (retval)
+			return retval;
+	}
 
 	if (!evdev->exist || client->revoked) {
 		retval = -ENODEV;
@@ -524,7 +532,7 @@ static ssize_t evdev_write(struct file *file, const char __user *buffer,
 
 	while (retval + input_event_size() <= count) {
 
-		if (input_event_from_user(buffer + retval, &event)) {
+		if (input_event_from_iter(from, &event)) {
 			retval = -EFAULT;
 			goto out;
 		}
@@ -558,11 +566,15 @@ static int evdev_fetch_next_event(struct evdev_client *client,
 	return have_event;
 }
 
-static ssize_t evdev_read(struct file *file, char __user *buffer,
-			  size_t count, loff_t *ppos)
+static ssize_t evdev_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct evdev_client *client = file->private_data;
 	struct evdev *evdev = client->evdev;
+	size_t count = iov_iter_count(to);
+	/* an empty read never waits, IOCB_NOWAIT doesn't change that one */
+	bool nonblock = file->f_flags & O_NONBLOCK ||
+			(iocb->ki_flags & IOCB_NOWAIT && count);
 	struct input_event event;
 	size_t read = 0;
 	int error;
@@ -574,8 +586,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		if (!evdev->exist || client->revoked)
 			return -ENODEV;
 
-		if (client->packet_head == client->tail &&
-		    (file->f_flags & O_NONBLOCK))
+		if (client->packet_head == client->tail && nonblock)
 			return -EAGAIN;
 
 		/*
@@ -588,7 +599,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		while (read + input_event_size() <= count &&
 		       evdev_fetch_next_event(client, &event)) {
 
-			if (input_event_to_user(buffer + read, &event))
+			if (input_event_to_iter(to, &event))
 				return -EFAULT;
 
 			read += input_event_size();
@@ -597,7 +608,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		if (read)
 			break;
 
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!nonblock) {
 			error = wait_event_interruptible(client->wait,
 					client->packet_head != client->tail ||
 					!evdev->exist || client->revoked);
@@ -1296,8 +1307,8 @@ static long evdev_ioctl_compat(struct file *file,
 
 static const struct file_operations evdev_fops = {
 	.owner		= THIS_MODULE,
-	.read		= evdev_read,
-	.write		= evdev_write,
+	.read_iter	= evdev_read,
+	.write_iter	= evdev_write,
 	.poll		= evdev_poll,
 	.open		= evdev_open,
 	.release	= evdev_release,
diff --git a/drivers/input/input-compat.c b/drivers/input/input-compat.c
index 8860a0730294..2aefa47d5e93 100644
--- a/drivers/input/input-compat.c
+++ b/drivers/input/input-compat.c
@@ -8,6 +8,7 @@
 #include <linux/export.h>
 #include <linux/sprintf.h>
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 #include "input-compat.h"
 
 #ifdef CONFIG_COMPAT
@@ -60,6 +61,56 @@ int input_event_to_user(char __user *buffer,
 	return 0;
 }
 
+int input_event_from_iter(struct iov_iter *from, struct input_event *event)
+{
+	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
+		struct input_event_compat compat_event;
+
+		if (!copy_from_iter_full(&compat_event,
+					 sizeof(struct input_event_compat),
+					 from))
+			return -EFAULT;
+
+		event->input_event_sec = compat_event.sec;
+		event->input_event_usec = compat_event.usec;
+		event->type = compat_event.type;
+		event->code = compat_event.code;
+		event->value = compat_event.value;
+
+	} else {
+		if (!copy_from_iter_full(event, sizeof(struct input_event),
+					 from))
+			return -EFAULT;
+	}
+
+	return 0;
+}
+
+int input_event_to_iter(struct iov_iter *to, const struct input_event *event)
+{
+	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
+		struct input_event_compat compat_event;
+
+		compat_event.sec = event->input_event_sec;
+		compat_event.usec = event->input_event_usec;
+		compat_event.type = event->type;
+		compat_event.code = event->code;
+		compat_event.value = event->value;
+
+		if (copy_to_iter(&compat_event,
+				 sizeof(struct input_event_compat), to) !=
+		    sizeof(struct input_event_compat))
+			return -EFAULT;
+
+	} else {
+		if (copy_to_iter(event, sizeof(struct input_event), to) !=
+		    sizeof(struct input_event))
+			return -EFAULT;
+	}
+
+	return 0;
+}
+
 int input_ff_effect_from_user(const char __user *buffer, size_t size,
 			      struct ff_effect *effect)
 {
@@ -139,6 +190,23 @@ int input_event_to_user(char __user *buffer,
 	return 0;
 }
 
+int input_event_from_iter(struct iov_iter *from, struct input_event *event)
+{
+	if (!copy_from_iter_full(event, sizeof(struct input_event), from))
+		return -EFAULT;
+
+	return 0;
+}
+
+int input_event_to_iter(struct iov_iter *to, const struct input_event *event)
+{
+	if (copy_to_iter(event, sizeof(struct input_event), to) !=
+	    sizeof(struct input_event))
+		return -EFAULT;
+
+	return 0;
+}
+
 int input_ff_effect_from_user(const char __user *buffer, size_t size,
 			      struct ff_effect *effect)
 {
@@ -162,4 +230,6 @@ int input_bits_to_string(char *buf, int buf_size, unsigned long bits,
 
 EXPORT_SYMBOL_GPL(input_event_from_user);
 EXPORT_SYMBOL_GPL(input_event_to_user);
+EXPORT_SYMBOL_GPL(input_event_from_iter);
+EXPORT_SYMBOL_GPL(input_event_to_iter);
 EXPORT_SYMBOL_GPL(input_ff_effect_from_user);
diff --git a/drivers/input/input-compat.h b/drivers/input/input-compat.h
index 99c87ceb923d..9534182b98b4 100644
--- a/drivers/input/input-compat.h
+++ b/drivers/input/input-compat.h
@@ -72,6 +72,12 @@ int input_event_from_user(const char __user *buffer,
 int input_event_to_user(char __user *buffer,
 			const struct input_event *event);
 
+struct iov_iter;
+
+int input_event_from_iter(struct iov_iter *from, struct input_event *event);
+
+int input_event_to_iter(struct iov_iter *to, const struct input_event *event);
+
 int input_ff_effect_from_user(const char __user *buffer, size_t size,
 			      struct ff_effect *effect);
 

-- 
2.55.0

