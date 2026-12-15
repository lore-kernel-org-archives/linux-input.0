Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292827;
	b=Vi/917dRXWFlClJaL92mf4Wtm56OnJV+ORFxPoaMoaUnq7TJOc1UpsuR3EtTRFqiqNFS
	 fKa6aFwU4I6NTXRQWDtokYRH6LWhJbLf7QV4eZYn0LV76a56dbjJLdls2yXWCQb0YtY2y
	 rGX9eQ97v+7p+C+U5o0R9Ycigc+w9aPROyDkoL5PB+msZ+LOWGvMIsZ3ij+I0x+GdQmX3
	 8q/MhbkrJOO0tLwL4BjULDd3e9kx7yUHCy4MPUqgu5R/22xqrdZ7lqoPz3SqtQ1lcRfN8
	 4MsxXJAA6dwLr5Juh91JhaLCouciJZcLumXxxG08qIeq0+j0soEKwBmlUjOMHJMkMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ONAt5KjJSiC4VKTT30YDF9crScHfs8fIcfqObbCgTOA=;
	b=wyJG9Ra9/NvpOPXVLhpcNRrlRTGjVDRnLoXlHKdOBr+SRmguke4K9EqkbJq0gVjjTGOm
	 oEstQvRkUuYMyY4etpFCg5E4INn+V3NtAf7/bzFavuJTtPR8PLFO6szSGJjYPAb7DxEoU
	 Dgseq35QI0T7tL6ZXEgL8/bci+2slYtbc9Qv2piDSPPjqVKDn5BMivQr/uVKkVYlfnb9K
	 g2gCIrTSOY9Y+ASwpoD8S7WyPdYyCZqjMJ8/pqtZtzmn1JRulY3Kjq8LGnN4pTDTSfTi1
	 J1t0q9lCl7TlAM7+mca5kA6uqwFngTmdx3+XUbPrqjjrdQOZrQjMb0pVkDEB6MAGAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Oc+fs2kl;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21236606A327
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21236606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Oc+fs2kl
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso155795eec.1
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 16:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292826; x=1797897626; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ONAt5KjJSiC4VKTT30YDF9crScHfs8fIcfqObbCgTOA=;
        b=Oc+fs2klXgB7azzjJCCWD8IKG1TVT8boBP8jV/v4oBnQ4+QdmKqROKKTwoLvkrPfgA
         0liaoGFRUxfsMTzwqGyL5pSH0eQqDGJdSQSKx+4mzHhfW83obr7PfyMKkgHiWjoyMlwZ
         7lnd7/YUhWqkTpnq7lw5npZxAkQ1N1UZeoX4wnz49ALMRuJxJNSMEO65f7z99Y6IkMUa
         z/xEfRxpE5pF3MeOWCasrBNpjsIVoJBun0CYzhPm+VqlNqvJ4nc/SkXnVsUxKE8jOWub
         OjZE2j5hxjOCD2ri97zdSxTWuDYEBn2hsibKP7ySizwkgAwAOEHnfZ6nU8rrKr0T7ZVO
         h7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292826; x=1797897626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONAt5KjJSiC4VKTT30YDF9crScHfs8fIcfqObbCgTOA=;
        b=srSDf0gn47V24EWiuB8e1+9G+bX9BdYCTNhVcmjJOcbURyWSZ0BTYZSXDeoHKIJd8D
         R1TfcG6wvay56zYPFuxJ4t0JM8+lP4HdvoVUmK/Y1VdVldK0yiFqZdaFvu5Frfbjfakf
         8qxriFJctf9qGAIEAiCGYXo/oBfv81WvE2g5q+k4p23XQlZairwZgv5zyzqYswiEdGjy
         +43ZWyB8eIeozSkvlFymQXRUZtdCHs4mizdLTrpnGo4EnyO+PgVoNyEsxCgl/F+AuFR2
         ARvHAsxF1yCtmdT/wGwk3jpZAoGFLC8aNBrhJ5lVT+1qqK4/3RHUXa3KPQZiM2Bh1fzP
         URpw==
X-Forwarded-Encrypted: i=1; AL+hErEi/YVyqagRYfoAbAzvdSYpCVVrpCTsSISGj+rwAEijtt/azhUkle28Is6ElEIgWyY5e18W/bAFmybt1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfPOVTPHBhKuP5E6nN0iUDck6LhErE2xFz76TtIKgrqAuppRd
	tgXnmTsgoNhTrTbHMW0GIx3PxgJobI49c6MllEbSk+/dGQdfnEcBAnSwbl0et8Ivcf2Gl7pPBrL
	KGLulkNk=
X-Gm-Gg: AZFdTZfSGYDvxuZwYn0AXVN3qfJsuoV0cAQUIutNsKCi26hsj3GytAx/sQ5bdu7aO1N
	jjm4fi8UjEPDBlrbZVexM+VwV8v57h/89U8JB3xHNYxRPPxPePYTZV8vdk25kOHjnYkCLdi4m+u
	UCwKVvEKCFAkPQbHRnta5+aoFZ8NdvBQn4OVQk24hg+wrpmzLW60v0e0ZZ0n75xLxsflnlOQawV
	q8UxrA3/ad5HStGXt2a/i4VRwGPSevqSqkiqLqdy9e0j2e7FXD5E8ZdzhBbDLnsFN31KhWnFyPq
	H03IUYInO+wZ1pwwe0SaRL1+HOkwlatfQdxHkwSTscNJHG1nxE1fP19iNeGBMd2AvgBEJRjDImt
	FV5osRv1nSUgNUR864j4nJW+L/GhcMGU9tSOuL/fqSbzmhN4eA6w4/zvWBO8V2/gz5oYbyj1s9T
	CvJ7ZQr99AqNwMh7Fdo/5Hi/OiwPj65VXkGg+IgLphQRQxfMBuVIvcWla5RGXqYrrVrK4Jhmroy
	JdtSP1LB+AU3oNKwRoEYcgLCWCex6IJelSLk6sKcFGRe4FOIpgWbLcEC6XPVO8lA6R+fz604X4g
	6UkeTsJADD9hmh6N5GfNSv1kLrCp/f20jr7YZTAY2JeCUJPkEmMs1BZQFfnuf7PUQtBzGEa+1OM
	PNVCJAKOX0tEOcXvVgICtlvgQky4ud8S2or3pHJBJKnKCUtyY
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389fc92e725mr8426339eec.6.1797292826229;
        Mon, 14 Dec 2026 16:00:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a025f0sm398597eec.15.2026.12.14.16.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 17:00:24 -0700
Subject: [PATCH v3 2/2] Input: uinput - convert read and write to iter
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
Message-Id: <20261214-nowait-input-v3-2-59d4ea364f22@kernel.dk>
References: <20261214-nowait-input-v3-0-59d4ea364f22@kernel.dk>
In-Reply-To: <20261214-nowait-input-v3-0-59d4ea364f22@kernel.dk>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

Convert uinput to read_iter and write_iter using the iov_iter event
helpers, treat IOCB_NOWAIT like O_NONBLOCK when waiting for events, and
set FMODE_NOWAIT on open. The legacy device setup write copies the setup
struct from the iterator.

Reads and writes take udev->mutex, which is held over copies to and
from userspace and over registering and unregistering the input device.
Don't wait for it for IOCB_NOWAIT, return -EAGAIN instead. poll doesn't
know about the mutex, so wake the waitqueue when it's dropped with
events left to read.

That was the last user of input_event_from_user() and
input_event_to_user(), remove them.

Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/input/input-compat.c | 68 ----------------------------------
 drivers/input/input-compat.h |  6 ---
 drivers/input/misc/uinput.c  | 88 ++++++++++++++++++++++++++++++--------------
 3 files changed, 61 insertions(+), 101 deletions(-)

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
index d32fa4b508fc..91db0e61bf14 100644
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
@@ -665,24 +673,46 @@ static ssize_t uinput_inject_events(struct uinput_device *udev,
 	return bytes;
 }
 
-static ssize_t uinput_write(struct file *file, const char __user *buffer,
-			    size_t count, loff_t *ppos)
+/*
+ * The mutex is held over copies to and from userspace, which can fault, and
+ * over registering the device. Don't wait for it for IOCB_NOWAIT.
+ */
+static int uinput_lock(struct uinput_device *udev, struct kiocb *iocb)
 {
-	struct uinput_device *udev = file->private_data;
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return mutex_trylock(&udev->mutex) ? 0 : -EAGAIN;
+
+	return mutex_lock_interruptible(&udev->mutex);
+}
+
+/*
+ * poll doesn't know about the mutex, a read that failed with -EAGAIN because
+ * of it needs a wakeup if there are events left.
+ */
+static void uinput_unlock(struct uinput_device *udev)
+{
+	mutex_unlock(&udev->mutex);
+	if (udev->head != udev->tail)
+		wake_up_interruptible(&udev->waitq);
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
 
-	mutex_unlock(&udev->mutex);
+	uinput_unlock(udev);
 
 	return retval;
 }
@@ -706,15 +736,16 @@ static bool uinput_fetch_next_event(struct uinput_device *udev,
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
@@ -723,34 +754,37 @@ static ssize_t uinput_events_to_user(struct uinput_device *udev,
 	return read;
 }
 
-static ssize_t uinput_read(struct file *file, char __user *buffer,
-			   size_t count, loff_t *ppos)
+static ssize_t uinput_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct uinput_device *udev = file->private_data;
+	size_t count = iov_iter_count(to);
+	/* an empty read never waits, IOCB_NOWAIT doesn't change that one */
+	bool nonblock = file->f_flags & O_NONBLOCK ||
+			(iocb->ki_flags & IOCB_NOWAIT && count);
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
 
-		mutex_unlock(&udev->mutex);
+		uinput_unlock(udev);
 
 		if (retval || count == 0)
 			break;
 
-		if (!(file->f_flags & O_NONBLOCK))
+		if (!nonblock)
 			retval = wait_event_interruptible(udev->waitq,
 						  udev->head != udev->tail ||
 						  udev->state != UIST_CREATED);
@@ -1102,7 +1136,7 @@ static long uinput_ioctl_handler(struct file *file, unsigned int cmd,
 
 	retval = -EINVAL;
  out:
-	mutex_unlock(&udev->mutex);
+	uinput_unlock(udev);
 	return retval;
 }
 
@@ -1147,8 +1181,8 @@ static const struct file_operations uinput_fops = {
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

