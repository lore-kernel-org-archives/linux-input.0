Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679248;
	b=fsXVox3ZscqzrHPMDkDvIjLB7y+FpdLdLuMe1miPcdjH+kUftDue5oHFpIVTMc3GO7p0
	 I1y6c3fDFUa6AzQrZcaCA5LxoC0zme7VX5BGqUdwcnnClQISFXJLWK6QW+glmwMFrE4BZ
	 8IuB2PbfJMZr38m/0jjAry0xl4O0Le73bcC8NAnLOHFOSR+on9reoybEN1xHGuenfwrDv
	 rbEQ9n2i1aKO/pnp3A8UEeoKu4NmbroEEKwNEaksverUiANiEjlMYeXQNK0nvOmzuAHp0
	 CwHFRp1oI6BtxLAigBSENDC+eFRWgHMC9Y0xBYbF/OiBaRkfNnaHxrAzFEb9YuStrrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=y6JFohF7Q9m3cHaeCJN4cKTmB49n8tZ92tvXV9VQEKU=;
	b=cYd97riLnVlfpR3NLYm0OyKvntiVnBMwJomx7e95tumOBZPVbM4mGxgrZI2sGbV5nGun
	 zA3+SpV0VfdeFMqSXlkarC6uVVRSve8KZD4qJ60HfLIiSjy24W8Mk1NaAbURUVebq7e0s
	 HpYuuJoC055t9qF2sLJkCf6aI+MrzK7juSa8IkdoojPuPbgcw9MGpFu/FKOqSdfbXvvUz
	 WS0znk5Rq72kKULr1an2beb9jnqZomwIOiDgjlzOYe4kSN/k3XRBnsZcYurnNVFnux8PL
	 QPMB3qWNjGtWEsubDltWHqJqlYLHf0t/gXRAGc0fCxyqRopXZc2g2qGLCvE4zX2UUgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kqjlrUk7;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC134606A335
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC134606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kqjlrUk7
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4593581c88.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679247; x=1797284047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6JFohF7Q9m3cHaeCJN4cKTmB49n8tZ92tvXV9VQEKU=;
        b=kqjlrUk7eoTHfrIsWb/06nQ3J2qaccJSn0LpyI/VI3TmF68+EBb0+umHJNI1+goF2P
         Ae0e6g+cY5vEnsKLBOsyIvHq6EhKPM/zUGMjFjkIeisaTLr1BJmzxvpn++JuA7VrZmOj
         ulC9pSm9SNuNvPtgIMNP+eUqlYCiOJ3oLhH+gZONTaaDltCICbMQpp7q++jtBdFfV+xy
         8Ho9eGI15WdslHpmYirezqjMU9IBXaKrdivCgA/h3tQuYqQluugLA7ScyBD5hKRYAjp8
         tBdmUK3Pj4daJHl4Ie52YKtOllbVFT7IxtN6r0t8eBD5hw0XzY7RbkjJy4lqtFVoDsIy
         SPqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679247; x=1797284047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6JFohF7Q9m3cHaeCJN4cKTmB49n8tZ92tvXV9VQEKU=;
        b=N6k8fb/c9r6Me2Z8GeUQrhZ0X3LX27wzZ1lTfkx81yiB+RYZw9ThMZPnpOW2s/Eiz2
         OUWPLeHj9aQsR/ylPTdz2TMSKZFCcFlqjnUCQCTfZkJZx0TVHap+oeO+qp3Y5eQDdwxn
         +BfuDjPRytkUvGiEfjwcWB+JeX1bbJpUbSykIzYfxOTHTxqXAE/x+9/JEZzyUfg2aoTw
         +JHStRcER2lQ9XxGQq/SrEKb1HVS9EwBgQdj3uIKmx3fHr5b7FeCiwM5b24N79AKm7zv
         q19SCSzCjWN/vr2FDSrkSPvTY0KegiNio59w2tvmhNBiuolypUIHu/hKiDkgyV0OMI6y
         t4BA==
X-Forwarded-Encrypted: i=1; AL+hErEtp8y5jhNn1MbBJEE8k2kXj52h59Qr6aDzrojoo7oiRU/uaygyjtErr4tkHu2ywnokVCe9QlOlvu7gsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnWFq/TBpA+FiWG9OgySxyr7VPfWTjVKhI3mn4mPRWujQop/2B
	mRvqdnYeJJKHuTv0DNTrQWdw19aR8EeUbdcvZhl7UxnAXqmFbA42aSMOj+hgCeDUEXzQbfQO3KN
	dbMD45A0=
X-Gm-Gg: AZFdTZe947YnB3NIwGctjebuRfgR7fCx1L9/QgrJqGP/AxQ172hTC42EpgY3AEqoL2X
	yn0TZ9MewhxMGUdiRMsZS1UHPVG0+aBZqYH0CHtoGLi02O62NnBqXs1J/RyVRZ1SzFpzOEUFALJ
	PGwcPKVYHEaMYFCxx9l0AkpUh21WwvjzYc2OtaKr08ZRAtMi5cTCIWO9FUC3Vv84L4C5XEnZZpQ
	IeS3SlapqXG0wcKHo0zJ1Nb7xupXu87NwdVolN8b2gkeZmnQEktUo1u68L61Abrds9Lk0JxfX3e
	vdIAkn4GBlRC6KmOuZe8Q/Sh8oOaahxBOcYbzAVCYIfMsrvpDpWV9EUG8MTRFX5w98sBSC3Aygs
	sOKny1CVN5pKtCSrd3IhHhg7H9P8XJw0edI9E/yVkqoUpsft7YXv7D4HL6YYZYSwKW2RLQoNOvh
	FUsxLm9jkMkTJzrM1t5uiZk6e0AQ1zzZPPdafCp2sK6BlvSQwjT5ytk8nVfeMXx6pSs4Z5j/8ka
	dPbh1ZejqlHd77afS4M1uND7ACE+49nwAdSGZcpIaf9295f3zDi4b0Kvv4/6dUZikLKymnxSPX+
	hhIrmJeQSGBR9rMLl29rXzT9dZ6uTgSPde1SoJeo3LMBUTTy9gyNxy6kQsDrsx2XigucYhsjvlG
	v5xKQvTgQFOHi51tJpw2i1CmGZdW9AAKyIDMADx2cI0fpsbNX
X-Received: by 2002:a05:693c:87d1:10b0:389:a992:beeb with SMTP id 5a478bee46e88-389a992c168mr1178571eec.14.1796679247053;
        Mon, 07 Dec 2026 13:34:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm50519900eec.2.2026.12.07.13.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:34:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:34:06 -0700
Subject: [PATCH 2/2] Input: uinput - convert read and write to iter based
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
Message-Id: <20261207-nowait-input-v1-2-1d624ff07b04@kernel.dk>
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
In-Reply-To: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

Convert uinput to read_iter and write_iter using the iov_iter event
helpers, treat IOCB_NOWAIT like O_NONBLOCK when waiting for events, and
set FMODE_NOWAIT on open. The legacy device setup write copies the setup
struct from the iterator.

That was the last user of input_event_from_user() and
input_event_to_user(), remove them.

Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/input/input-compat.c | 68 --------------------------------------------
 drivers/input/input-compat.h |  6 ----
 drivers/input/misc/uinput.c  | 54 +++++++++++++++++++++--------------
 3 files changed, 32 insertions(+), 96 deletions(-)

diff --git a/drivers/input/input-compat.c b/drivers/input/input-compat.c
index 2aefa47d5e93..ba53f3f82241 100644
--- a/drivers/input/input-compat.c
+++ b/drivers/input/input-compat.c
@@ -13,54 +13,6 @@
 
 #ifdef CONFIG_COMPAT
 
-int input_event_from_user(const char __user *buffer,
-			  struct input_event *event)
-{
-	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
-		struct input_event_compat compat_event;
-
-		if (copy_from_user(&compat_event, buffer,
-				   sizeof(struct input_event_compat)))
-			return -EFAULT;
-
-		event->input_event_sec = compat_event.sec;
-		event->input_event_usec = compat_event.usec;
-		event->type = compat_event.type;
-		event->code = compat_event.code;
-		event->value = compat_event.value;
-
-	} else {
-		if (copy_from_user(event, buffer, sizeof(struct input_event)))
-			return -EFAULT;
-	}
-
-	return 0;
-}
-
-int input_event_to_user(char __user *buffer,
-			const struct input_event *event)
-{
-	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
-		struct input_event_compat compat_event;
-
-		compat_event.sec = event->input_event_sec;
-		compat_event.usec = event->input_event_usec;
-		compat_event.type = event->type;
-		compat_event.code = event->code;
-		compat_event.value = event->value;
-
-		if (copy_to_user(buffer, &compat_event,
-				 sizeof(struct input_event_compat)))
-			return -EFAULT;
-
-	} else {
-		if (copy_to_user(buffer, event, sizeof(struct input_event)))
-			return -EFAULT;
-	}
-
-	return 0;
-}
-
 int input_event_from_iter(struct iov_iter *from, struct input_event *event)
 {
 	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
@@ -172,24 +124,6 @@ int input_bits_to_string(char *buf, int buf_size, unsigned long bits,
 
 #else
 
-int input_event_from_user(const char __user *buffer,
-			 struct input_event *event)
-{
-	if (copy_from_user(event, buffer, sizeof(struct input_event)))
-		return -EFAULT;
-
-	return 0;
-}
-
-int input_event_to_user(char __user *buffer,
-			const struct input_event *event)
-{
-	if (copy_to_user(buffer, event, sizeof(struct input_event)))
-		return -EFAULT;
-
-	return 0;
-}
-
 int input_event_from_iter(struct iov_iter *from, struct input_event *event)
 {
 	if (!copy_from_iter_full(event, sizeof(struct input_event), from))
@@ -228,8 +162,6 @@ int input_bits_to_string(char *buf, int buf_size, unsigned long bits,
 
 #endif /* CONFIG_COMPAT */
 
-EXPORT_SYMBOL_GPL(input_event_from_user);
-EXPORT_SYMBOL_GPL(input_event_to_user);
 EXPORT_SYMBOL_GPL(input_event_from_iter);
 EXPORT_SYMBOL_GPL(input_event_to_iter);
 EXPORT_SYMBOL_GPL(input_ff_effect_from_user);
diff --git a/drivers/input/input-compat.h b/drivers/input/input-compat.h
index 9534182b98b4..2759cea00ae1 100644
--- a/drivers/input/input-compat.h
+++ b/drivers/input/input-compat.h
@@ -66,12 +66,6 @@ static inline size_t input_event_size(void)
 
 #endif /* CONFIG_COMPAT */
 
-int input_event_from_user(const char __user *buffer,
-			 struct input_event *event);
-
-int input_event_to_user(char __user *buffer,
-			const struct input_event *event);
-
 struct iov_iter;
 
 int input_event_from_iter(struct iov_iter *from, struct input_event *event);
diff --git a/drivers/input/misc/uinput.c b/drivers/input/misc/uinput.c
index d32fa4b508fc..cd8a81a64830 100644
--- a/drivers/input/misc/uinput.c
+++ b/drivers/input/misc/uinput.c
@@ -30,6 +30,7 @@
 #include <linux/overflow.h>
 #include <linux/spinlock.h>
 #include <linux/input/mt.h>
+#include <linux/uio.h>
 #include "../input-compat.h"
 
 #define UINPUT_NAME		"uinput"
@@ -412,6 +413,7 @@ static int uinput_open(struct inode *inode, struct file *file)
 
 	file->private_data = newdev;
 	stream_open(inode, file);
+	file->f_mode |= FMODE_NOWAIT;
 
 	return 0;
 }
@@ -543,8 +545,9 @@ static int uinput_abs_setup(struct uinput_device *udev,
 
 /* legacy setup via write() */
 static int uinput_setup_device_legacy(struct uinput_device *udev,
-				      const char __user *buffer, size_t count)
+				      struct iov_iter *from)
 {
+	size_t count = iov_iter_count(from);
 	struct uinput_user_dev	*user_dev;
 	struct input_dev	*dev;
 	int			i;
@@ -561,9 +564,13 @@ static int uinput_setup_device_legacy(struct uinput_device *udev,
 
 	dev = udev->dev;
 
-	user_dev = memdup_user(buffer, sizeof(struct uinput_user_dev));
-	if (IS_ERR(user_dev))
-		return PTR_ERR(user_dev);
+	user_dev = kmalloc_obj(*user_dev);
+	if (!user_dev)
+		return -ENOMEM;
+	if (!copy_from_iter_full(user_dev, sizeof(*user_dev), from)) {
+		kfree(user_dev);
+		return -EFAULT;
+	}
 
 	udev->ff_effects_max = user_dev->ff_effects_max;
 
@@ -634,8 +641,9 @@ static bool is_valid_timestamp(const ktime_t timestamp)
 }
 
 static ssize_t uinput_inject_events(struct uinput_device *udev,
-				    const char __user *buffer, size_t count)
+				    struct iov_iter *from)
 {
+	size_t count = iov_iter_count(from);
 	struct input_event ev;
 	size_t bytes = 0;
 	ktime_t timestamp;
@@ -650,7 +658,7 @@ static ssize_t uinput_inject_events(struct uinput_device *udev,
 		 * count to let userspace know that it got it's buffers
 		 * all wrong.
 		 */
-		if (input_event_from_user(buffer + bytes, &ev))
+		if (input_event_from_iter(from, &ev))
 			return -EFAULT;
 
 		timestamp = ktime_set(ev.input_event_sec, ev.input_event_usec * NSEC_PER_USEC);
@@ -665,13 +673,12 @@ static ssize_t uinput_inject_events(struct uinput_device *udev,
 	return bytes;
 }
 
-static ssize_t uinput_write(struct file *file, const char __user *buffer,
-			    size_t count, loff_t *ppos)
+static ssize_t uinput_write(struct kiocb *iocb, struct iov_iter *from)
 {
-	struct uinput_device *udev = file->private_data;
+	struct uinput_device *udev = iocb->ki_filp->private_data;
 	int retval;
 
-	if (count == 0)
+	if (iov_iter_count(from) == 0)
 		return 0;
 
 	retval = mutex_lock_interruptible(&udev->mutex);
@@ -679,8 +686,8 @@ static ssize_t uinput_write(struct file *file, const char __user *buffer,
 		return retval;
 
 	retval = udev->state == UIST_CREATED ?
-			uinput_inject_events(udev, buffer, count) :
-			uinput_setup_device_legacy(udev, buffer, count);
+			uinput_inject_events(udev, from) :
+			uinput_setup_device_legacy(udev, from);
 
 	mutex_unlock(&udev->mutex);
 
@@ -706,15 +713,16 @@ static bool uinput_fetch_next_event(struct uinput_device *udev,
 }
 
 static ssize_t uinput_events_to_user(struct uinput_device *udev,
-				     char __user *buffer, size_t count)
+				     struct iov_iter *to)
 {
+	size_t count = iov_iter_count(to);
 	struct input_event event;
 	size_t read = 0;
 
 	while (read + input_event_size() <= count &&
 	       uinput_fetch_next_event(udev, &event)) {
 
-		if (input_event_to_user(buffer + read, &event))
+		if (input_event_to_iter(to, &event))
 			return -EFAULT;
 
 		read += input_event_size();
@@ -723,10 +731,13 @@ static ssize_t uinput_events_to_user(struct uinput_device *udev,
 	return read;
 }
 
-static ssize_t uinput_read(struct file *file, char __user *buffer,
-			   size_t count, loff_t *ppos)
+static ssize_t uinput_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct uinput_device *udev = file->private_data;
+	bool nonblock = file->f_flags & O_NONBLOCK ||
+			iocb->ki_flags & IOCB_NOWAIT;
+	size_t count = iov_iter_count(to);
 	ssize_t retval;
 
 	if (count != 0 && count < input_event_size())
@@ -739,18 +750,17 @@ static ssize_t uinput_read(struct file *file, char __user *buffer,
 
 		if (udev->state != UIST_CREATED)
 			retval = -ENODEV;
-		else if (udev->head == udev->tail &&
-			 (file->f_flags & O_NONBLOCK))
+		else if (udev->head == udev->tail && nonblock)
 			retval = -EAGAIN;
 		else
-			retval = uinput_events_to_user(udev, buffer, count);
+			retval = uinput_events_to_user(udev, to);
 
 		mutex_unlock(&udev->mutex);
 
 		if (retval || count == 0)
 			break;
 
-		if (!(file->f_flags & O_NONBLOCK))
+		if (!nonblock)
 			retval = wait_event_interruptible(udev->waitq,
 						  udev->head != udev->tail ||
 						  udev->state != UIST_CREATED);
@@ -1147,8 +1157,8 @@ static const struct file_operations uinput_fops = {
 	.owner		= THIS_MODULE,
 	.open		= uinput_open,
 	.release	= uinput_release,
-	.read		= uinput_read,
-	.write		= uinput_write,
+	.read_iter	= uinput_read,
+	.write_iter	= uinput_write,
 	.poll		= uinput_poll,
 	.unlocked_ioctl	= uinput_ioctl,
 #ifdef CONFIG_COMPAT

-- 
2.55.0

