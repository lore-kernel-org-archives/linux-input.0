Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841343;
	b=CSCBSZ0rR7gMqGDlzqMBt+hWbXnI3IG3fJBor1NsCFcb/K+VOAp2bvUzEuI3yHW17lqH
	 hkD6MSsJOAZ2q8VlIKJBu4PUHJSHM/US3ix15exzudM9m4d1+Y5K6GzrDMnY7tAjMqwEw
	 cSyfHD1x/7UKqLXNozrAIhYJgZb4HomRRFT40q05j49vZB1SwaC+LAb0kpCv3WCS+IuFX
	 RmgSFxQBBBZMCHdOmpbtCdv8+6JxQeVnxrlnHlJm1kmmA4uN0wT55R/RJniJOPmzsGk34
	 rhhjwgtJS1twt3KqMbvae9FoR1/CSiblt9SrDxSPbD0HDTPW0JCEWn9GboDv1rUpjOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4tYR1msz29w53IAW3OI2MxG1zNyav94/nEA0bcUrVxo=;
	b=qsMVEAECZzAkNxhUHy0XNP8NwVbVfe+0M3I02Na+KOZUMMtAhYjMkZYB9arcwEvHdx7I
	 JdyTsp+7xP/bEjOsh9+Td4LBUOkldq3h3ut+Du9HeiKBIYYvLwTfMnUYrjU84WhlLcgEL
	 67FZWlMhICiD7XhMGZrCC/D91AB7kXxg2azfDztwIv1YVp/InAvivysVfJqC5hfMqOFJg
	 ZdRbsfyqBGJcWSiMWFFqOEiOJbUjV3Gz/g/aKNUFjULrL8yCtbfr0cyPmpUnqzj7aYaso
	 PfPfRacx/YN8PxdlH0ENg4orjONIvVRNBbvcCQK3JDbLFgZeKhsyb/TOJfjzGXg8guQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=exix5Xu5;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C21606A687
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C21606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=exix5Xu5
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4d3dc583029so935872fac.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841342; x=1797446142; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tYR1msz29w53IAW3OI2MxG1zNyav94/nEA0bcUrVxo=;
        b=exix5Xu5zjIgx8Kyz+wPn/RjDz61SAnTXxiK7VHCZ7Vcu2iV0TAnYuS5pfmZgRQH7x
         DtCmWknyuYZD3E/FmFwy7lcbURHTGLPu/Nud1Zf0lbzvO5iHi36XWcc8t7SPuiUhUqhk
         J2cEAtC2I5RQirkYFyEPt7CwhlOUleEQlgK7J8JSxeRSpVEw8D0rX2CzFXvg8wYx+j48
         jZM1lbYwSTTZZe95XjuoVrJ2647BTDr8Me59XTi6WHvvZHaF/OJsYmlZ9cQCFI0vIh2V
         5YMKHGviA63vxeq+SgbnLBNo9qh/N4wZlSkKCFVRWlQg4oZ/1jIRVb179PjsY6r1O+xQ
         41YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841342; x=1797446142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4tYR1msz29w53IAW3OI2MxG1zNyav94/nEA0bcUrVxo=;
        b=PQO+h0ShuoIUjvcdKmDLVRWX5nAqfcW7CYgSAsEnYBEZh6TYsBooLInFiwseilmhdL
         /98lNU3N3w+jINb0xRRzNJ9DKriSTUEBWUA8NfB3pNaoCLGvQK3DIBVfK+bP1RuugT/P
         +ni9LFK8y8s6osnX5QUQ3ciVXXL/SDi/OfqhlFajJyI5pHm7CUOpPkkJzw+eCsuF0gFA
         iltDfZJ61F2OHYJavyp8FUFw0+f62kOw2hfKXwNfbx9rq5BbK1Fm9rJlmYEOyePxCIZi
         m/vMVjqv7p0gBhD7JpxQkkyKcqmwZ9gdB9aKV/R2Iye3DNhVLauHCChuGgKmPM0PApKY
         416A==
X-Forwarded-Encrypted: i=1; AL+hErGMF8qAxvSFvtc5V+k3jA/LGBDJgyeIFt1QZmUK4A7URmSaqJ5cXJJ2wezOSgftyN9c2m/DDsFQFeaXJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8kWkVpuiBdBJIstpt5dlDXG/FJ4pr+wGWGZK5gjhX7d5fnKz0I
	m4ZmRFHeNzxn0Er5yuCXNIG4JPDGm71++8ZqfS91wfbbU03WP+zXdmopvitGTaQUeZpaHkd2uWL
	Lnoo1Q/c=
X-Gm-Gg: AZFdTZenNI5/HO3PpdJ4aemIlm4xJyWH2lMCrA+fI4q4u1q1ABeg+GmEbECRo32V3ww
	daOwARgBJ+6P1rLfnp0Iebd+QoSMtUjlKXk6p8+1U4DIe3fsiFUDyseoM2LGMVxd83lZENqtadf
	9pejwseD86EIbpaWHup1/VGFpocAQTjFL7vJLxWbQHqJuCbSiW4S2xHXJWOkr/HdKz95cekJ1zT
	/d2Nc/eBssd/7pjafXCYXp5qveCkrRmMZLUB8lDJ+efKNVA13k0NsamwEL+yLbMBNUxP4C7gAHP
	gNGepL69yhoQh/lmFGmQu1Pp1Vi/1PJ5+p1xcd3XBvOLQ9INLF+cj4cIClIr+mWqDrUa4lWg/Y0
	VtvSQnTu0Ty/o7WCjHlDhyQoz97p0bJHlRuNNamrueOQraDsCi7K/mj1qY6LVLUs7YyRKRo43rM
	VuY5c2MoVMrF1jxrI8v6ZNgh/9a4tc15OTOJXAP1cK5is1hM76CBEL31bzCa2lsbvfic9qvHt2g
	s0k0vIuBZiQnWa6BI2FxTVq+gzaQbcxmPf++Yf5pIbNrHt1nGN7bQAzgXZS/38ZQmzHZkdfzeHr
	6mgL4cT6NZ6tomsopStEvHRG0hmnfUtohyWDNarKC6qzo1wnGCwfwqqEo6pygFrLR5f4q615dQf
	J5Es134c3su9CK/qE1PbWBI/vgmdTA5rIzQqvedUeksJhjnQ=
X-Received: by 2002:a05:6808:4f09:b0:4f3:36ff:e521 with SMTP id 5614622812f47-57f93f0e5a1mr2495893b6e.58.1796841342103;
        Wed, 09 Dec 2026 10:35:42 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9600a633sm2199807b6e.5.2026.12.09.10.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:40 -0700
Subject: [PATCH v2 2/2] Input: uinput - convert read and write to iter
 based ops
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
Message-Id: <20261209-nowait-input-v2-2-a255fbfe60e1@kernel.dk>
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
In-Reply-To: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

Convert uinput to read_iter and write_iter using the iov_iter event
helpers, treat IOCB_NOWAIT like O_NONBLOCK when waiting for events, and
set FMODE_NOWAIT on open. The legacy device setup write copies the setup
struct from the iterator.

Reads and writes take udev->mutex, which is held over registering and
unregistering the input device. Don't wait for it for IOCB_NOWAIT,
return -EAGAIN instead.

That was the last user of input_event_from_user() and
input_event_to_user(), remove them.

Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/input/input-compat.c | 68 --------------------------------------------
 drivers/input/input-compat.h |  6 ----
 drivers/input/misc/uinput.c  | 67 +++++++++++++++++++++++++++----------------
 3 files changed, 43 insertions(+), 98 deletions(-)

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
index d32fa4b508fc..d1be3eed7e6c 100644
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
@@ -665,22 +673,30 @@ static ssize_t uinput_inject_events(struct uinput_device *udev,
 	return bytes;
 }
 
-static ssize_t uinput_write(struct file *file, const char __user *buffer,
-			    size_t count, loff_t *ppos)
+/* The mutex is held over device registration, don't wait for IOCB_NOWAIT */
+static int uinput_lock(struct uinput_device *udev, struct kiocb *iocb)
 {
-	struct uinput_device *udev = file->private_data;
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return mutex_trylock(&udev->mutex) ? 0 : -EAGAIN;
+
+	return mutex_lock_interruptible(&udev->mutex);
+}
+
+static ssize_t uinput_write(struct kiocb *iocb, struct iov_iter *from)
+{
+	struct uinput_device *udev = iocb->ki_filp->private_data;
 	int retval;
 
-	if (count == 0)
+	if (iov_iter_count(from) == 0)
 		return 0;
 
-	retval = mutex_lock_interruptible(&udev->mutex);
+	retval = uinput_lock(udev, iocb);
 	if (retval)
 		return retval;
 
 	retval = udev->state == UIST_CREATED ?
-			uinput_inject_events(udev, buffer, count) :
-			uinput_setup_device_legacy(udev, buffer, count);
+			uinput_inject_events(udev, from) :
+			uinput_setup_device_legacy(udev, from);
 
 	mutex_unlock(&udev->mutex);
 
@@ -706,15 +722,16 @@ static bool uinput_fetch_next_event(struct uinput_device *udev,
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
@@ -723,34 +740,36 @@ static ssize_t uinput_events_to_user(struct uinput_device *udev,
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
 		return -EINVAL;
 
 	do {
-		retval = mutex_lock_interruptible(&udev->mutex);
+		retval = uinput_lock(udev, iocb);
 		if (retval)
 			return retval;
 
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
@@ -1147,8 +1166,8 @@ static const struct file_operations uinput_fops = {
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

