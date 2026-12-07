Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679254;
	b=qb6EHFgmcvZHtbHPwWt4ojzC4cVVeBv8DhV1pseOqjHWL73b9dJVfrzbFdFPsSOba4xM
	 SNu3LDv/7iEy6S45onMG6u7cs6BjTQjjY1qMMeTXhSlUPeb1rRpA7qleFuQEvWRqUjq0l
	 Tp8xmbZ9RUcsCAMbp9E0ncYobeuSKbGBdSekupJA7aoLTkPKPVlMUEVJw4lDR3YICLH7c
	 VZQ+WsaYTu1lEHG9C0kYXFVUM/vZ6LcDD1l3wd1LDQt2aR+Pk0ppa/fP5S2jQPBUK2k4d
	 UdSUuV0GrN/bAgdRE/wJIQ4BV0YQ6E5EEb51/PavwS7ZoWk/T74iA700oJeOAon1qAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jZbRDgpnHNC0lWkCVnKvgkh5gDo8cwdDnmA9Vtef2vs=;
	b=JUVRnZlY3vyPeOCjy6Eooyj8U3bv5CXKe6FWfxc9aOZPuJQy/nOEFEiTFU2ZvvUO5ary
	 8oSbPF7XWrlgl/o9M9EJ1ag6KRH6oyUTFUcAV4g3WT3HACSCudjnG9LCifnh+CX0c8Pq0
	 rnLKxh82oxcie93WGSCpsRuImXPFooRbtlXJCkmwbo2Gcu02+cMFNQlw3Np5OSeIJQifO
	 lQ+DxbO/x9dd0FHfahqVzF3aUZI6MQb2dkKrwGj9iJi/fHJB1FhajogdPU27ZyJWLvEFJ
	 9kC9YUuTrycaZsN5bAlPLwSJA+jEBkaWtOURQdnGSui+jIJWr5lmQjm96jgJk6pM4zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="qd5jX/UH";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737D4606A32F
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qd5jX/UH
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5df1f13so4610449c88.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679254; x=1797284054; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jZbRDgpnHNC0lWkCVnKvgkh5gDo8cwdDnmA9Vtef2vs=;
        b=qd5jX/UHbl7azF3ASRKWzNBpXJAlAglWqFAfI4zgkZdn1xG2XK8pW7diV6CSm8mrxy
         k6uvlBGkAEqpl3gpoiffLekUYx7ftAh/36YauhLTRNnR/4BJYSjAMdvsPkNQO0OfRTd5
         v+kYGBcaHjdYEK4zHNEpkq0loxGHv0caaOU0xirVUdGZQYUybAIjUBW7Ieup46h0tLkK
         hXVE3UcS6QFWgp+1EVJ6emyIN5xpbK7n+B2SHKUMJomEDzDbwSVP7nKe2ENb4AeZ+8+b
         ldVufUd+ofdX1l5xNzSUdiIA/CIrg6nUCYK8hR1AePfi/VLT4t9Hk/mpYwSI4ImFd8p5
         c4Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679254; x=1797284054;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZbRDgpnHNC0lWkCVnKvgkh5gDo8cwdDnmA9Vtef2vs=;
        b=gcyorwcmyxV6fCmW1b3dyoa/uC0HVo+HOxOCnifB9Bfg7ziIVzQky5hkwykfWc4B1G
         jlHCD5zM9g6Ctsx2gVKOiYqJYCw6dr0CqS4TOkQlbFFbalgQwZgiVpOfp5g1/JPokafG
         kNQrge69UK9rfl/h0ANEv8qdQ9g3+zBRaEzh2jvrIcglw/seKa2UkRwX4Ed2UfXyYhAV
         pD2oHW0SFWXh4c7mf/u+9qPcs/KBNE/nc4uqLLhsI5eY1SLEN33co1JqgErHG1dIXUow
         9v4BxVFcqQ4Rx6jCeaYPwT7jpVk/BLPj6HFKYTjXwdroe5SUFt9ffwLX0t0jTJhpIUDu
         nWgw==
X-Forwarded-Encrypted: i=1; AL+hErExL3pJM5QEnuOQunzaRAi6hwMRjVc9GO4inBsTxoC41oqwrTa4s2i5lXJmN8xJ/SNsHdfUEr+DmqPmXw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9owA7OUMAk+5LFvORgtl2kSGnF/L3vzEQI4du/hbQOv7jMqPg
	A5emh/05FjfcbNB2cutQlG679mBE1PcSbSe0w2NIO9wC1qgnHKJknpNcoddtRB6GvTY=
X-Gm-Gg: AZFdTZcSQxaLBDNZeVc4PpslFrY1VUEJmAAj3ZaILSoNaMZHlzXFSqCI1lolxbmPrXm
	KuyLzqWMVvoOxu7xB8jLdstLy2ZyMW0K5Yl7v/30eUJ50oIcJHUFgradjE68JFN05re+eaaNcdU
	XE+u8N3OdPKSEVBl+k+T21p2Oc5D1igqu++zkZWPoLj4TQtzeWl+ViORNLUGf3NJmf/1WJtQ0/8
	Y5+Pqp5V+r0pNlYRL7NFXzv2C1fbF+6j86M8oxrFqr9qgWuE9NPFNuG8E1uJxE0gY6AB+RbWFEf
	hpm5kee2nQbc/YhwP69PceYDXZ4O4EdKWbz77fHV2t70B18RvMzICZwQEJ/CDdCrgDQXa8WKfT7
	ucZ7i4ipO5s/+e3uqy1SId4hXM6cgEz5AFKW3YsMMtUrBfhQviRauMK1Gnta1cM+8KcRJGWrFBL
	jfBdooZsW4U+pc0fdY+SlefEaWWrYi2Oa+d19AuZK7JEpgRKgZPICiWdYMF1KOZoXiH1UvJKn99
	llrCCp7sk5Vr6W1ofITQENJxxdvD1ab78XDSRX7iBM0w62Hdy1l01u9aRQwd4+x62Ehk24kmTF5
	4/t7t6L66EeqcDXjaNy8UD0CP4/PkWs2oiVq6+pX4fpG5hnMKTpNQ/Xhjn8pNRYXTblhczT87Fb
	qxfFPuGO6F13Q9W4RRPqLuPlonhOLXBmyM5gsoAS1oUrBVCeY
X-Received: by 2002:a05:701a:cc95:20b0:1b5:bcda:2c7e with SMTP id a92af1059eb24-1b5d7114b2dmr11015844c88.16.1796679253529;
        Mon, 07 Dec 2026 13:34:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38566630c88.1.2026.12.07.13.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:34:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:34:12 -0700
Subject: [PATCH 2/2] HID: hidraw: convert read to read_iter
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
Message-Id: <20261207-nowait-hid-v1-2-78bec4a8b6c2@kernel.dk>
References: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
In-Reply-To: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

hidraw reads go through ->read, which can't be told about IOCB_NOWAIT,
so io_uring has to hand them to io-wq. Convert read to read_iter, treat
IOCB_NOWAIT like O_NONBLOCK when waiting for a report, and set
FMODE_NOWAIT on open.

Writes send the report to the device synchronously and can't be done
without waiting, so they stay a ->write. io_uring then hands them to
io-wq, and RWF_NOWAIT isn't supported for them.

Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/hidraw.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 9129fabed181..66f43ea154dc 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -29,6 +29,7 @@
 #include <linux/string.h>
 
 #include <linux/hidraw.h>
+#include <linux/uio.h>
 
 static int hidraw_major;
 static struct cdev hidraw_cdev;
@@ -43,9 +44,11 @@ static inline bool hidraw_is_revoked(struct hidraw_list *list)
 	return list->revoked;
 }
 
-static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count, loff_t *ppos)
+static ssize_t hidraw_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct hidraw_list *list = file->private_data;
+	size_t count = iov_iter_count(to);
 	int ret = 0, len;
 	DECLARE_WAITQUEUE(wait, current);
 
@@ -68,7 +71,8 @@ static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count,
 					ret = -EIO;
 					break;
 				}
-				if (file->f_flags & O_NONBLOCK) {
+				if (file->f_flags & O_NONBLOCK ||
+				    iocb->ki_flags & IOCB_NOWAIT) {
 					ret = -EAGAIN;
 					break;
 				}
@@ -91,7 +95,7 @@ static ssize_t hidraw_read(struct file *file, char __user *buffer, size_t count,
 			count : list->buffer[list->tail].len;
 
 		if (list->buffer[list->tail].value) {
-			if (copy_to_user(buffer, list->buffer[list->tail].value, len)) {
+			if (copy_to_iter(list->buffer[list->tail].value, len, to) != len) {
 				ret = -EFAULT;
 				goto out;
 			}
@@ -319,6 +323,7 @@ static int hidraw_open(struct inode *inode, struct file *file)
 	list_add_tail(&list->node, &hidraw_table[minor]->list);
 	spin_unlock_irqrestore(&hidraw_table[minor]->list_lock, flags);
 	file->private_data = list;
+	file->f_mode |= FMODE_NOWAIT;
 out_unlock:
 	up_write(&minors_rwsem);
 out:
@@ -556,7 +561,7 @@ static long hidraw_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static const struct file_operations hidraw_ops = {
 	.owner =        THIS_MODULE,
-	.read =         hidraw_read,
+	.read_iter =    hidraw_read,
 	.write =        hidraw_write,
 	.poll =         hidraw_poll,
 	.open =         hidraw_open,

-- 
2.55.0

