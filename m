Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679247;
	b=QuvRnbtd7dnCVm8foczQb+FX2LcdKc8x5zLlktsdR930K9Pa7Z4WN2OGfPwR76qe1/eN
	 ug0zT5qJ1V4uJZDR4YtN7yUP28wYk0+ll6I0MgRlr3W9N7Sdb14p10cLvKkIDf6GqsGFL
	 m+uHW8TycmClcq/nDyjIPr94tMVxm7Nm3vLnYfj07o7mHco7rNJm0dSjwNvhmjpBVSCRP
	 GI2S7vvvNyYLmLc+mohAxnHn6mMFqend7ngkjwx9MmPM4gnDou1CN4EqU9Ow7L0IxcW+K
	 caolRn34Q7tIzF8MCpYSEu0az6hHmoNNekS8A0CQDyybSUyZapa5QFxEmGex7BUM1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hSg2hT4jRPF2+7M4iAaxo8tXfopv0aQPNe9hkgOEclA=;
	b=QsdEEfeUHq0afv7OWcIRfyTmse83fR+mnWa8d0JnaIIWFffL6iAzq+iUTtmBWC8+oNle
	 +Vl8qM4HeRlD3nY2UxyCTTDZglZ2Fjm406q904cW/wDCJf5fN81idyQQ27eRfw5pXKTJM
	 A5PJBunDAjOBhg9CAMzcYW3Udgd0/gzhudBGjudVY5yr4xaCJji51DXbLIsMrUwYtaSna
	 X2US9Ita9pBQGaRJIZSe51DGQxrfi1ggRmVZcmL9S1Q7ZZgouBwbW2CtkeKrBiXUpiHuD
	 JSXuse6l5Fljop6wWkJEZPXLOKNNwzbqWqDSBs3va9RS+ZuGMf8zW3WhVpR98wqc6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YQn0Bcjr;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD3A606A330
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD3A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YQn0Bcjr
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so6932259eec.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679246; x=1797284046; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSg2hT4jRPF2+7M4iAaxo8tXfopv0aQPNe9hkgOEclA=;
        b=YQn0BcjrlWg5BpXQxaD1YFKUFuGDnKnwIGboBHFBqyEqdydpBNIDLrER9rMFIR7SGs
         sl0ff5AkMWJ7eIldhfHCjAXDUOWXkYJuywA8s63/OJwePvvudlSNxLnBSEwFzbMkjtAf
         RL7TWekk3GMV4YCpB+KD48w/xcBkRAiMIYRHAuw424SeS3q41FHQ6RtHYVb+F6h5RePJ
         GGv6f8sFTV8eiAQWxhmEe1CNB9Wcgsss57Y54ExmfMY9HdLhTxLL4WkvGgC4v+gUHJZs
         YmgVblAhvum4xKBGCvnUzZSZw7Re5jcqC9Mr+/xbbEZqTBWm9VyWj0NPh6JrqXYQ3lvZ
         7kdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679246; x=1797284046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSg2hT4jRPF2+7M4iAaxo8tXfopv0aQPNe9hkgOEclA=;
        b=pf+ANzFRnnbmcuANSgh/CxJnoaMnxA0Zs6gfawyPkGMF2uqSC7wwCo9Jsa8vepGfPx
         cHqfze3s9Gl2HLkQD8aPc9uOUQGhDx2FTZdKa8eRBkCHNcipcbUtAsJrTUU7vzaCy74e
         HkqiLeKeMokrtXpwC57VWpqwHA+ELdFnd1GlrE0XQMOsOps6eLSk1FdjW8+BeHsGWeqA
         D8a/25TVWadIwEg49QpM4R7q0ymIftXpx5jzWaah1/mahkbLIoMyZLJLy+51Rnn0/FkO
         +4I/cxlk6nCG+6LodAvwoSruI18mpsM8itQxrTFX+j9ADTzEcHUoLayUuQ+wsyBgqaEJ
         9Ntw==
X-Forwarded-Encrypted: i=1; AL+hErHUUFcSHccKcLnL2Jf7DMEH4CSwyh+XadH8r8uz/zZ5mrzjqOFoBd4LORPvlZE8C4x68lwTyJnezI9RFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOlGgLRB5LbM4MXyCEZqh9Ph5i4iyS8OSA/JY+LzrIhF2TGUbg
	9enikmMPjVkNvx/lwWosnvJFgIGtZzbVb2ZvM7rwEAQSHSZSjlDeLzkVjC71eQJ0FZQcRmziMrJ
	BKj9PQYQ=
X-Gm-Gg: AZFdTZc88IJSHGSx+8Z7a7tcQbGQNA8/3Pkag+8S6EndsA9iIzdyBQviegEQYGBh+DN
	LU+XL6yPrMgdOdoR3LKKr5L292MLHfFykG/IhO33+SYH/8tMcAhz9bAihREX+I/gSLb+QP/FrrP
	VhgT+W8+T1uKK09Ef1uTklkdBG7NUSlRm7RybgpqYqT0FnGq9LjdV483nuR+k87pL7PvbO8WLXV
	e7s5NjfDSrtnttADOf1PZ/3m8M4LIq0wOD1WW8B1Zw6jA+x1DGxSKCD4F6+rfuCsnVPVrLdABWz
	fugXZizhSmMsTpJpVjfkKGVR6jmJXNxKyJlBBhVtbqooRaIgegYOqyVgMXIMqWZzpEmtq2zfjRe
	KuY7/4MurkbHb0ziCLp5q+1PzvyKxE2LWQbiI+bN0C3XjF8iHE/tBooMXr867F4jweRXWKpXVdS
	u/CchY/LXREwmDHbpui4Q85jhLXLAdFNhLydasP21Rgsgbol/zD7G2Qjbd9brqgpGXuY8jGPYYd
	sTp2AUwo/0xJYH3afnEYLyBBuUCLFziw9quL+684ZyAsTdC+7UO/gVnIUNj4NtTRdBC7N2R/eNq
	DQ+GFY9VB8EigyCL628xdX76lwBel8UzAX30uh6aE7S/p6XcE6rrxSIqvCMulWkJaWbkuhDyErG
	wp0Ttnx+9d+O8WFSc4ECTQx5ArOcAZWujpiRZFyMQf2sNxjF/
X-Received: by 2002:a05:7300:cf0f:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-387520d05d0mr11840964eec.8.1796679246244;
        Mon, 07 Dec 2026 13:34:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm50519900eec.2.2026.12.07.13.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:34:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:34:05 -0700
Subject: [PATCH 1/2] Input: evdev - convert read and write to iter based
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
Message-Id: <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk>
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
In-Reply-To: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

evdev reads and writes go through ->read and ->write, which can't be
told about IOCB_NOWAIT, so io_uring has to hand them to io-wq for a
blocking event device. Add input_event_from_iter() and
input_event_to_iter(), convert evdev to read_iter and write_iter, treat
IOCB_NOWAIT like O_NONBLOCK when waiting for events, and set
FMODE_NOWAIT on open.

Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/input/evdev.c        | 28 ++++++++++--------
 drivers/input/input-compat.c | 70 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/input/input-compat.h |  6 ++++
 3 files changed, 92 insertions(+), 12 deletions(-)

diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
index 8bfaaa45e0b9..74a67f57b916 100644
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
 
@@ -524,7 +526,7 @@ static ssize_t evdev_write(struct file *file, const char __user *buffer,
 
 	while (retval + input_event_size() <= count) {
 
-		if (input_event_from_user(buffer + retval, &event)) {
+		if (input_event_from_iter(from, &event)) {
 			retval = -EFAULT;
 			goto out;
 		}
@@ -558,11 +560,14 @@ static int evdev_fetch_next_event(struct evdev_client *client,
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
@@ -574,8 +579,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		if (!evdev->exist || client->revoked)
 			return -ENODEV;
 
-		if (client->packet_head == client->tail &&
-		    (file->f_flags & O_NONBLOCK))
+		if (client->packet_head == client->tail && nonblock)
 			return -EAGAIN;
 
 		/*
@@ -588,7 +592,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		while (read + input_event_size() <= count &&
 		       evdev_fetch_next_event(client, &event)) {
 
-			if (input_event_to_user(buffer + read, &event))
+			if (input_event_to_iter(to, &event))
 				return -EFAULT;
 
 			read += input_event_size();
@@ -597,7 +601,7 @@ static ssize_t evdev_read(struct file *file, char __user *buffer,
 		if (read)
 			break;
 
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!nonblock) {
 			error = wait_event_interruptible(client->wait,
 					client->packet_head != client->tail ||
 					!evdev->exist || client->revoked);
@@ -1296,8 +1300,8 @@ static long evdev_ioctl_compat(struct file *file,
 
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

