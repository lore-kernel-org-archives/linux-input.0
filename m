Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679254;
	b=BiUqCOq9YEy7qygScrgtVIuYjDm43tBFNkmTi43A/ZlikDyuj0Y+q5h0eXuby+B5XORU
	 NdWSn3Qd5zonr3/zk6pWb4xQpLoSIvhSm5na4xLGDLoMgSL9cHCVH/lZNCAQxVyv8W/0j
	 AicUX83Zsu1j8MhFmVZl2/sYC1th6RvUXc/9pMLzn+LB3tMmX0rKGLqroJorzZXaRlSTg
	 g7dpcGMumja4W+dTp581lXgYiZIwsHAMsoJx0ooFb1yszay+HwpDxzoYZw75F1A05yHXQ
	 2cxhG7UlW1n5Anlax03fZm6D6a8tE9lAZzfUcXVXTFMH4iQoYbHpAAouIBNSJqGfV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gkA2sedEsagMAExhiF63rfwg/hgk5iNP8YPhz62RVxw=;
	b=th+9IuSOzxEhgPkMmi0G1UF9tGZZP9zU5r8P2RJeeIsKTMR8n6rjgK6J2Ysy+8MfyZa8
	 CktuvKDcEUK9eL3eP8lcoFDCix6cOYroA/7BM2RBfE8DQxE2Xg7JFChFw33x8g2VsC3tB
	 YP9EElfOIv/TYF/k1Da8/j6a/1gCTQAC7hAWEqXyjW9IZODyCGmQnY2d8TonZ9JEJMyp2
	 3W/CNQkC70KMvtk1SEmomGhACvf6BdgC6BZ9hJNAaldkSEQ/6DcJY4e0+Xnhd0bOeEH7t
	 I9ympwBAE52eU0FrLn6dv8u5h7vYmxK2fP+QXjCGK029VtT62Sj5rDzOMl7+XEklgQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rH2pHA+O;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952E9606A31C
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952E9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rH2pHA+O
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1593254c88.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679253; x=1797284053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkA2sedEsagMAExhiF63rfwg/hgk5iNP8YPhz62RVxw=;
        b=rH2pHA+OrpBsUGnGMPndaXQ+T/jUQnVivUFSoQ7YJg1UmkvkuOQLmgJHUPPhw/kGv0
         ZFmd12qvnmzEJMAr2l18w1Ajx0Na4HuYD3xDlHyvFKyVF47qAW6aDo1R29fT3JGKt9X9
         4E2mgwVbdJZdxcVBEsiUyYDDWVQL3114gUnz8zSlWtF9a00G+3aGaXjaJngm5u+bQSqY
         sSomOuhkzMS8ua0eWOa8upVSgJm6F1jjSbzFEuBNiS0QLRVgW1ypUo353Kq2UaPNhXh4
         w+oEKY60OtpX0HomjQUEuUjIDO7pVjSMwZJDjsxRN3bGU1RT7hnd+OJWkMENW3t+1MuX
         NSZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679253; x=1797284053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkA2sedEsagMAExhiF63rfwg/hgk5iNP8YPhz62RVxw=;
        b=uvLRVm+TgO4OCoKTfYMWpkUdjpJefTqnXx7KGjKfTeyg7S8gFkNqWgOKthN2gU5MWP
         M/6k1a+cKYbB7gK7xjwnEsuw88tBlfNA7P29ywDx+sfEB54qg/+UwMSvpAPo6yyCZnw9
         JsA5SYeUVr5OceA6PhleUvyBFPmVlPg8IPS99NAoYbs6VaNpZxv/I5QDgKVdZIXwvVlk
         VaBztzEmYVkLAvxx48GQ5LmQYf2OsCfIV1LaB2xRc+JapjeckQpP8Vs7KOC/ocxZcBB7
         o/42GofTocGzCoWm1dL4M5kddgeRpY0kcBIAdnVJf8i7dw2XeI4Q9qGPJMFjO/qZNtRA
         YRUw==
X-Forwarded-Encrypted: i=1; AL+hErEbwKO8zJnjKQqJWHdiayZxMcyTQIP0xxjf/AnHAtIFUA63UsjxjqC2RHp74i2NRh2jgF9IWPSylWOAoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7H6O81e06l4AFaySjckCWtmQFSpFlB86H+Cfu+a8RjNOQjIN5
	aqVropFETkXs2AXzUKmqu2FlllDygX1QVU+y6lNG6SSO2tI0+YvOr6XsWIkQWb39QEk=
X-Gm-Gg: AZFdTZeAjKaXBKfLVGigAk/K7Zyy2ms1k0JTLfbPgZ6k1USZp5c765MM3SBoCxiVMQd
	j9Wje+UaehCIW5cl/SX7kPw764pQNR7fev9Y7DtVX4KfkWCm9zboD26NIBoTGLxykFsMF8mF2Mn
	ELeiCXZMbOZLsU20jEKcUCXBPxVL2EtacC5TsucpNKMOzyHrwrZZgpTQXYMvHqbksTuwF7LG2gz
	ZA80esNp8sT/M8ZSobtbBZAV+Kn749dasmykJtjoHoXzs6vOLH+zckfs09eY/USccecbKmsY1Zd
	RyHlk2Z0RElnOeEKWtZxBqXAS1kIEuNodIlCIf3t3VXhAfmk90PBxm3sHGF3ZX6ius0QQKUH6gw
	Zhcma09Mf8WWhaznaVO6hQXd3DHebfEjzLvdaBtgIzjMi6Bpb2lBhKLe127o0xXz6vHMU9Iaqy4
	mzxXvXmCFhPxbbq1pywxoCtEp0vNmPU57KUolpsulaj9q94QE1ywY2Gl+JtxLfsfdnzDh0G6RmU
	L6XcvssPB6vqDwXxDfDllUzo6faPMKWWoHslkoWpamkzLvDwo9cO61nz6Lu/gud+wfabZwri9JP
	kbkgvlXkDhuwIfvbMYvRfhJTh01bgIM44KDrDls8yzu08IGHrKs4hRjR1osdkddZvUMRkF2K02l
	PhGZlE5QHYDMwJlzPO41A76dq3kwpEtZR+jBhDGkXdhsoImPv/g==
X-Received: by 2002:a05:701b:240f:b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5d7103a66mr11363737c88.29.1796679252570;
        Mon, 07 Dec 2026 13:34:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38566630c88.1.2026.12.07.13.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:34:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:34:11 -0700
Subject: [PATCH 1/2] HID: uhid: convert read and write to iter based ops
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
Message-Id: <20261207-nowait-hid-v1-1-78bec4a8b6c2@kernel.dk>
References: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
In-Reply-To: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

uhid reads and writes go through ->read and ->write, which can't be told
about IOCB_NOWAIT, so io_uring has to hand them to io-wq. Convert both to
iter based ops, treat IOCB_NOWAIT like O_NONBLOCK when waiting for
events, and set FMODE_NOWAIT on open.

UHID_DESTROY waits for the HID device to be torn down, fail it with
-EAGAIN for IOCB_NOWAIT. The other events don't wait.

Cc: David Rheinsberg <david@readahead.eu>
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/uhid.c | 47 ++++++++++++++++++++++++++++-------------------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
index 37b60c3aaf66..f152a2ec8ffa 100644
--- a/drivers/hid/uhid.c
+++ b/drivers/hid/uhid.c
@@ -21,6 +21,7 @@
 #include <linux/sched.h>
 #include <linux/spinlock.h>
 #include <linux/uhid.h>
+#include <linux/uio.h>
 #include <linux/wait.h>
 
 #define UHID_NAME	"uhid"
@@ -416,13 +417,13 @@ struct uhid_create_req_compat {
 	__u32 country;
 } __attribute__((__packed__));
 
-static int uhid_event_from_user(const char __user *buffer, size_t len,
+static int uhid_event_from_iter(struct iov_iter *from, size_t len,
 				struct uhid_event *event)
 {
 	if (in_compat_syscall()) {
 		u32 type;
 
-		if (get_user(type, buffer))
+		if (!copy_from_iter_full(&type, sizeof(type), from))
 			return -EFAULT;
 
 		if (type == UHID_CREATE) {
@@ -437,10 +438,10 @@ static int uhid_event_from_user(const char __user *buffer, size_t len,
 			if (!compat)
 				return -ENOMEM;
 
-			buffer += sizeof(type);
 			len -= sizeof(type);
-			if (copy_from_user(compat, buffer,
-					   min(len, sizeof(*compat)))) {
+			if (!copy_from_iter_full(compat,
+						 min(len, sizeof(*compat)),
+						 from)) {
 				kfree(compat);
 				return -EFAULT;
 			}
@@ -467,19 +468,20 @@ static int uhid_event_from_user(const char __user *buffer, size_t len,
 			kfree(compat);
 			return 0;
 		}
-		/* All others can be copied directly */
+		/* All others can be copied directly, type included */
+		iov_iter_revert(from, sizeof(type));
 	}
 
-	if (copy_from_user(event, buffer, min(len, sizeof(*event))))
+	if (!copy_from_iter_full(event, min(len, sizeof(*event)), from))
 		return -EFAULT;
 
 	return 0;
 }
 #else
-static int uhid_event_from_user(const char __user *buffer, size_t len,
+static int uhid_event_from_iter(struct iov_iter *from, size_t len,
 				struct uhid_event *event)
 {
-	if (copy_from_user(event, buffer, min(len, sizeof(*event))))
+	if (!copy_from_iter_full(event, min(len, sizeof(*event)), from))
 		return -EFAULT;
 
 	return 0;
@@ -650,6 +652,7 @@ static int uhid_char_open(struct inode *inode, struct file *file)
 
 	file->private_data = uhid;
 	stream_open(inode, file);
+	file->f_mode |= FMODE_NOWAIT;
 
 	return 0;
 }
@@ -669,10 +672,11 @@ static int uhid_char_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
-static ssize_t uhid_char_read(struct file *file, char __user *buffer,
-				size_t count, loff_t *ppos)
+static ssize_t uhid_char_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct uhid_device *uhid = file->private_data;
+	size_t count = iov_iter_count(to);
 	int ret;
 	unsigned long flags;
 	size_t len;
@@ -682,7 +686,7 @@ static ssize_t uhid_char_read(struct file *file, char __user *buffer,
 		return -EINVAL;
 
 try_again:
-	if (file->f_flags & O_NONBLOCK) {
+	if (file->f_flags & O_NONBLOCK || iocb->ki_flags & IOCB_NOWAIT) {
 		if (uhid->head == uhid->tail)
 			return -EAGAIN;
 	} else {
@@ -701,7 +705,7 @@ static ssize_t uhid_char_read(struct file *file, char __user *buffer,
 		goto try_again;
 	} else {
 		len = min(count, sizeof(**uhid->outq));
-		if (copy_to_user(buffer, uhid->outq[uhid->tail], len)) {
+		if (copy_to_iter(uhid->outq[uhid->tail], len, to) != len) {
 			ret = -EFAULT;
 		} else {
 			kfree(uhid->outq[uhid->tail]);
@@ -717,10 +721,11 @@ static ssize_t uhid_char_read(struct file *file, char __user *buffer,
 	return ret ? ret : len;
 }
 
-static ssize_t uhid_char_write(struct file *file, const char __user *buffer,
-				size_t count, loff_t *ppos)
+static ssize_t uhid_char_write(struct kiocb *iocb, struct iov_iter *from)
 {
+	struct file *file = iocb->ki_filp;
 	struct uhid_device *uhid = file->private_data;
+	size_t count = iov_iter_count(from);
 	int ret;
 	size_t len;
 
@@ -735,7 +740,7 @@ static ssize_t uhid_char_write(struct file *file, const char __user *buffer,
 	memset(&uhid->input_buf, 0, sizeof(uhid->input_buf));
 	len = min(count, sizeof(uhid->input_buf));
 
-	ret = uhid_event_from_user(buffer, len, &uhid->input_buf);
+	ret = uhid_event_from_iter(from, len, &uhid->input_buf);
 	if (ret)
 		goto unlock;
 
@@ -758,7 +763,11 @@ static ssize_t uhid_char_write(struct file *file, const char __user *buffer,
 		ret = uhid_dev_create2(uhid, &uhid->input_buf);
 		break;
 	case UHID_DESTROY:
-		ret = uhid_dev_destroy(uhid);
+		/* waits for the device to be torn down */
+		if (iocb->ki_flags & IOCB_NOWAIT)
+			ret = -EAGAIN;
+		else
+			ret = uhid_dev_destroy(uhid);
 		break;
 	case UHID_INPUT:
 		ret = uhid_dev_input(uhid, &uhid->input_buf);
@@ -800,8 +809,8 @@ static const struct file_operations uhid_fops = {
 	.owner		= THIS_MODULE,
 	.open		= uhid_char_open,
 	.release	= uhid_char_release,
-	.read		= uhid_char_read,
-	.write		= uhid_char_write,
+	.read_iter	= uhid_char_read,
+	.write_iter	= uhid_char_write,
 	.poll		= uhid_char_poll,
 };
 

-- 
2.55.0

