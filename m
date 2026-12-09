Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841342;
	b=MAut9QdS6DhS6sg9qG9Ay+4/RfcDVrm0XU+X+81nwTc+6Ops0JKXwveh9QCgu/bl0dGm
	 OUMGBTuSCi887P5MAS3NOvlrJWR7ZWMpE8WmxCJgS7OF8pJvNE2gS/aYT40o6EsLkN5jG
	 6pg9Tx+v+/NTF0GC63g1FCNjfXTiLWP8gPKWpRUSnAKEiOqSGhiIHPizmA1IvuBtNpiFJ
	 Q+EsqqnxRp1yzGEJj4oBiJHiKfbI7ELDtVf9QZN0rNetk0FhXPAjzFAU49XVExj+Ns/9E
	 93rBIpb2+lnHQMVdcwD9I2+wJzth7W9CRmhM8TtL4AyxnKPrixRnFiSTPWUpwqCGTpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aav89b4GnqjveXhNat6epRbA2EaWYALNIoHdunrIvBU=;
	b=oIIP+bJrAVfdLSz1oYFirf7djk49/yYhrHh0U1UVjReoTURCmvq1a4X3BXPdVWflKpmI
	 urPBofHaK0iz1kCcgzG4v/k7M6/VQEmOKTPgH8+Hrjs6dKNHU1FeJd8eIdkEzyFvXupQB
	 +SkpyWtAinMNED5gdZhR04o2M9U8kvNHT3WL2eFqWOqTgbym3yY4BlM/T/gk0DQtKxdpL
	 cUUVE0pqh4BLR+XPGgJs+oe25BpDill2kwq2zGRIcVUjlOe3u+rtjKqMeIIgY53w5+Y62
	 2ZiPVhqdNyhXoAwrK9T4V/BOTX8e6dDgLdM31jHqvmI1HxBSLgBjPjsGQl5mEaIqH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WxyH+fJQ;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8AC606A689
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8AC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WxyH+fJQ
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8629ef48703so611743a34.3
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841341; x=1797446141; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aav89b4GnqjveXhNat6epRbA2EaWYALNIoHdunrIvBU=;
        b=WxyH+fJQYbM+KTCOfWyEsZLRWaNbQGV6fTmi8YGQAWFzLVjAsP2AfNFr/TsvoxKWrb
         divWYDQJ/YDko6VBQa1OVhoUHIlUDUi2WZ4QjROBiy0xyrp3Ebh6CM6EGHDEqUM+ia7T
         3jUh4OFJ7ozc4hNgy/qpPA4hFLt5mTty9Daun2ca0930PJTYq/feO0shdrtsFjRQty3G
         iMnbTUc2xMIlftfhO9FYn8Ed3hi2xRERaUa7PPDrYLs/VygH8RZh6lug36UPBVkxrWuF
         xL2Ed/RoXzT8MKTwxiyigWBe6aQc0xKRzIAQ0TtB95EtV2r/7W/XXgzPObMAJFTDq9lF
         3A6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841341; x=1797446141;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aav89b4GnqjveXhNat6epRbA2EaWYALNIoHdunrIvBU=;
        b=VnUykg21zuXMQQbnlY7Bn68FeMSIVcB8HQ8HZh1ZqmdjUK270CEdcl96LvHsR+/64h
         lSN/KqE49J9Iuq6HSj/gNTg9/IhmKGGFbQTj0mFBBOgvXbxkun/29903XsvJHMWm4pEb
         q/gFfohAkaNVWdraLgY3aNQlWrGBjUh/uzk7aKUT6zWBlRfYs68ThmjZpQsqd6qTX3rL
         m+GfzE3qDN1q3ePXHKVUeOiUeu58jOdshoAm6RJZYQaC1X44czfioILrzNlWNYhL13Tp
         SQPhaSBlk4S/BMSmvW7yj+HmUuFWcYKkKvzrnZ0xURNH3TH7SKR5vLBZ9d7MgYpWO2Uf
         Q73g==
X-Forwarded-Encrypted: i=1; AL+hErHQKttyaW8C0tpUEkyxNl271sjg5CGDe1YaB2AGMl+HVGb7ivEMXzR+nlTnnQJrsVpjENl3FeicrfvRdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdfZ73KTLC3V6GE4+YCxnnZaI4fNGC4f7r+505/Ko/Nfb6eLpx
	8diMcPs/ezqB2FVk+qjn9A6+cNYfMLamcUNMQw3mu6BLzSs4v3UZahD5aTDXDM1nzziNBznH1Qx
	YswyZaPU=
X-Gm-Gg: AZFdTZcuRJAL2NQ13vA/QXuLkuqlzdifTSKEf1NeKo/0IlL8DKzutuFo+BhysTkpKg+
	UHu4sgpJDf0yDjx+d9n6BTpfmmC7Q+cCwjLWGRoo3xi5Dxt8XBaX5Br2F9WL1CxXNFUMCxc7nNc
	c8wfql+hlz1jSSC6O0nUnUaWnTclumZhn63Al+0lWhOln5aJJh+dsJD72rjDDLrSlahc6a7JlBn
	QBTJZx6ZD9f9qZMM/xBZscitJ2xo2k7iIkD8bxG5YGugm3tPPjbuIdNbQLtf6PAOGBB2Gtb5ptD
	MnloJaQ0/km1eJoTZ2+a39pUuNckfpSq6DeXMm7tj2dF+GJJbuSQjqAXr+4nzJow0ijO3s03oPk
	J8Y0HIVLxI9myElsMhe1mQ8BliCDahZiO0rYh/e5VzcyZ/sjvxQT6JQSE/XHvLq5WTYlQXnbFFo
	XnAr71EpMbZTVgnzQYUIHk5MSLgrJEFRDYWklEHHkpHneNvSWZfp6f99qrMZTXQfhsFJDNh//x1
	cW0JikpzJHK+Fbiux71pOUPzGIPpWev9FvQyDx5HFoKLuZc74NW/XCliqPYpxCTy7gy1ywsLH05
	SHAEntwHRYZESta0/ljYhvhkMOfMQSzYeNC2OaX97kWz3noQ6SS3BoGqEhRRdpR0jinDBnRSdXq
	JM86eBS751ZpEBvH/ZMyOb43DDv/yNOp/sm+Fys2W+bv8S4A=
X-Received: by 2002:a05:6808:4f09:b0:4f9:a153:8446 with SMTP id 5614622812f47-57f93eb6bfbmr2552456b6e.38.1796841340928;
        Wed, 09 Dec 2026 10:35:40 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9600a633sm2199807b6e.5.2026.12.09.10.35.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:39 -0700
Subject: [PATCH v2 1/2] Input: evdev - convert read and write to iter based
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
Message-Id: <20261209-nowait-input-v2-1-a255fbfe60e1@kernel.dk>
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
In-Reply-To: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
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
 drivers/input/evdev.c        | 40 +++++++++++++++----------
 drivers/input/input-compat.c | 70 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/input/input-compat.h |  6 ++++
 3 files changed, 101 insertions(+), 15 deletions(-)

diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
index 8bfaaa45e0b9..20bf3db03068 100644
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
@@ -558,11 +566,14 @@ static int evdev_fetch_next_event(struct evdev_client *client,
 	return have_event;
 }
 
-static ssize_t evdev_read(struct file *file, char __user *buffer,
-			  size_t count, loff_t *ppos)
+static ssize_t evdev_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct evdev_client *client = file->private_data;
 	struct evdev *evdev = client->evdev;
+	bool nonblock = file->f_flags & O_NONBLOCK ||
+			iocb->ki_flags & IOCB_NOWAIT;
+	size_t count = iov_iter_count(to);
 	struct input_event event;
 	size_t read = 0;
 	int error;
@@ -574,8 +585,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		if (!evdev->exist || client->revoked)
 			return -ENODEV;
 
-		if (client->packet_head == client->tail &&
-		    (file->f_flags & O_NONBLOCK))
+		if (client->packet_head == client->tail && nonblock)
 			return -EAGAIN;
 
 		/*
@@ -588,7 +598,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		while (read + input_event_size() <= count &&
 		       evdev_fetch_next_event(client, &event)) {
 
-			if (input_event_to_user(buffer + read, &event))
+			if (input_event_to_iter(to, &event))
 				return -EFAULT;
 
 			read += input_event_size();
@@ -597,7 +607,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		if (read)
 			break;
 
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!nonblock) {
 			error = wait_event_interruptible(client->wait,
 					client->packet_head != client->tail ||
 					!evdev->exist || client->revoked);
@@ -1296,8 +1306,8 @@ static long evdev_ioctl_compat(struct file *file,
 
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

