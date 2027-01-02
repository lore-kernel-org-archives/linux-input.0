Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894589;
	b=WE/pflDduufX7PR+ZYAXRjo4W0Qvp1L/nBTn3boPPbxtOvcFji0Wb/pTZ+xaLRrQhe3z
	 7GKWWeZH3b1TZGfFhxiJTobgbXqU5yDQI8mwb/bzGHWA+feqJbVWa0UPNKNNzZ6YKeXkJ
	 L9JwfuHUXaFRrTM+4plMGrGhyVj/7iEm0fsHree23XUljJSMmuXJFvfPC7ZscAfvkl670
	 96lrjBCPZh/0CdcSiySD3Bqy1eHQ6+GKrdPNjGeYppT/CXXuBTjH9PWn2chNG5IzPdo4m
	 /e5Z1nkDbTlR1gpKC8gUAsIzc5HdZBu1KknQFSVWQxZgSSHoa/N1Om7yYPhxpf5cN5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894589;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QK+ZbhjmfW1c2DFUaFL0JkGZRh+p8syWMuRCJDhiK9k=;
	b=0lnTctTiRZj8FQrGajvCfeJfQvtqxF1BFmkEqHb7vZMnzDYye7+2bI3oYhVjXrL8i6/d
	 dA+fg/0toJL9YfiiudTU/eRP0q3iTX+M3aEviZispZCtn5Y+v1vv/6s+BXKqzEIe5AbAM
	 eQmc0SC+tFxvbvJ3DntbaCSZ4A7a1dBHZ4lPvpKNjqiUPXqqz/8kK2Cig4jeJSp+ZsmbI
	 uVSUJljpw885hyvqPpEqYngfp4mlnXIxb6Qnkx9jsP5UeP0TrA+W7AYYb8lQildP+ryme
	 p1sIlDPGmCUo9Tz6ZaqzcOVrWUSsgr8Y6kO9hSqEiRbDcVGCxqtCbA1TegOcQ6RiWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DF5p6Rmo;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D48606A31F;
	Sat,  2 Jan 2027 12:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DF5p6Rmo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QK
	+ZbhjmfW1c2DFUaFL0JkGZRh+p8syWMuRCJDhiK9k=; b=DF5p6RmooSaaRUs4+6
	K8qF+/r3JY+X9rO3Or6FIogP02PYz3UsjxGrOAINXdGtAMDVEsZt3DqFk85t/vOX
	jUYUx4eCiITvNmZhwhXKtDe/kO0Kx+NjpCEE1vG+IH3Dwige8jXAY1Kwr293IT9V
	u3etEboJaiazPsqOaCTdjFMtE=
Received: from rog (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3d9XX8zhryRoDSw--.35745S2;
	Sat, 02 Jan 2027 20:55:52 +0800 (CST)
From: Wenpeng He <zeknes@163.com>
To: Stefan Achatz <erazor_de@users.sourceforge.net>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Hyunwoo Kim <imv4bel@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+43e24a1b51c50bb61dbf@syzkaller.appspotmail.com
Subject: [PATCH] HID: roccat: fix sleeping in atomic context in roccat_report_event()
Date: Sat,  2 Jan 2027 20:55:44 +0800
Message-ID: <20270102125544.2190142-1-zeknes@163.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3d9XX8zhryRoDSw--.35745S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jr1kur13Jr47WryUJw45GFg_yoWfAFWxpF
	4fKF9IkF15Wry5Wr47XF4UXr1Utw1vva4rK34DGw12kay29r9I9FyrCFW2934YyryxtF4D
	WayYqrn5Aa18Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-fHUUUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7Rgcl2s489ifAgAA3b

roccat_report_event() is called from USB HID URB completion handlers in
interrupt/softirq context, yet it acquires two sleeping mutexes
(device->readers_lock and device->cbuf_lock). This triggers
"BUG: sleeping function called from invalid context" and lockdep
"Invalid wait context" warnings.

Replace readers_lock and cbuf_lock with a single spinlock_t cbuf_lock
protecting both the readers list and the circular buffer. In
roccat_open(), device->open and the sleeping hid_hw_power()/hid_hw_open()
calls are already serialized by devices_lock, so only the readers list
insertion and initial cbuf_end read need cbuf_lock (which also fixes the
previously unlocked read of device->cbuf_end). In roccat_read(), copy the
report into a temporary kernel buffer under cbuf_lock before calling
copy_to_user() outside the spinlock. In roccat_report_event(), defer
kfree() of the replaced report until after releasing cbuf_lock.

Fixes: cacdb14b1c8d ("HID: roccat: Fix use-after-free in roccat_read()")
Reported-by: syzbot+43e24a1b51c50bb61dbf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=43e24a1b51c50bb61dbf
Signed-off-by: Wenpeng He <zeknes@163.com>
---
 drivers/hid/hid-roccat.c | 105 +++++++++++++++++++++------------------
 1 file changed, 58 insertions(+), 47 deletions(-)

diff --git a/drivers/hid/hid-roccat.c b/drivers/hid/hid-roccat.c
index 4ed8822fec2..0932951951e 100644
--- a/drivers/hid/hid-roccat.c
+++ b/drivers/hid/hid-roccat.c
@@ -23,6 +23,7 @@
 #include <linux/cdev.h>
 #include <linux/poll.h>
 #include <linux/sched/signal.h>
+#include <linux/spinlock.h>
 #include <linux/hid-roccat.h>
 #include <linux/module.h>
 
@@ -46,8 +47,6 @@ struct roccat_device {
 	struct device *dev;
 	struct hid_device *hid;
 	struct list_head readers;
-	/* protects modifications of readers list */
-	struct mutex readers_lock;
 
 	/*
 	 * circular_buffer has one writer and multiple readers with their own
@@ -55,7 +54,8 @@ struct roccat_device {
 	 */
 	struct roccat_report cbuf[ROCCAT_CBUF_SIZE];
 	int cbuf_end;
-	struct mutex cbuf_lock;
+	/* protects readers list and circular buffer */
+	spinlock_t cbuf_lock;
 };
 
 struct roccat_reader {
@@ -88,8 +88,6 @@ static void roccat_free_device(struct kref *ref)
 		kfree(device->cbuf[i].value);
 
 	devices[device->minor] = NULL;
-	mutex_destroy(&device->readers_lock);
-	mutex_destroy(&device->cbuf_lock);
 	kfree(device);
 }
 
@@ -100,17 +98,32 @@ static ssize_t roccat_read(struct file *file, char __user *buffer,
 	struct roccat_device *device = reader->device;
 	struct roccat_report *report;
 	ssize_t retval = 0, len;
+	unsigned long flags;
+	u8 *buf = NULL;
 	DECLARE_WAITQUEUE(wait, current);
 
-	mutex_lock(&device->cbuf_lock);
+	/*
+	 * If report is larger than requested amount of data, rest of report
+	 * is lost!
+	 */
+	len = min_t(size_t, device->report_size, count);
+	if (len) {
+		buf = kmalloc(len, GFP_KERNEL);
+		if (!buf)
+			return -ENOMEM;
+	}
+
+	spin_lock_irqsave(&device->cbuf_lock, flags);
 
 	/* no data? */
 	if (reader->cbuf_start == device->cbuf_end) {
 		add_wait_queue(&device->wait, &wait);
-		set_current_state(TASK_INTERRUPTIBLE);
 
 		/* wait for data */
-		while (reader->cbuf_start == device->cbuf_end) {
+		for (;;) {
+			set_current_state(TASK_INTERRUPTIBLE);
+			if (reader->cbuf_start != device->cbuf_end)
+				break;
 			if (file->f_flags & O_NONBLOCK) {
 				retval = -EAGAIN;
 				break;
@@ -124,10 +137,9 @@ static ssize_t roccat_read(struct file *file, char __user *buffer,
 				break;
 			}
 
-			mutex_unlock(&device->cbuf_lock);
+			spin_unlock_irqrestore(&device->cbuf_lock, flags);
 			schedule();
-			mutex_lock(&device->cbuf_lock);
-			set_current_state(TASK_INTERRUPTIBLE);
+			spin_lock_irqsave(&device->cbuf_lock, flags);
 		}
 
 		set_current_state(TASK_RUNNING);
@@ -135,31 +147,32 @@ static ssize_t roccat_read(struct file *file, char __user *buffer,
 	}
 
 	/* here we either have data or a reason to return if retval is set */
-	if (retval)
-		goto exit_unlock;
+	if (retval) {
+		spin_unlock_irqrestore(&device->cbuf_lock, flags);
+		goto exit_free;
+	}
 
 	report = &device->cbuf[reader->cbuf_start];
-	/*
-	 * If report is larger than requested amount of data, rest of report
-	 * is lost!
-	 */
-	len = device->report_size > count ? count : device->report_size;
+	if (len)
+		memcpy(buf, report->value, len);
+	reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
 
-	if (copy_to_user(buffer, report->value, len)) {
+	spin_unlock_irqrestore(&device->cbuf_lock, flags);
+
+	if (len && copy_to_user(buffer, buf, len))
 		retval = -EFAULT;
-		goto exit_unlock;
-	}
-	retval += len;
-	reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
+	else
+		retval = len;
 
-exit_unlock:
-	mutex_unlock(&device->cbuf_lock);
+exit_free:
+	kfree(buf);
 	return retval;
 }
 
 static __poll_t roccat_poll(struct file *file, poll_table *wait)
 {
 	struct roccat_reader *reader = file->private_data;
+	unsigned long flags;
 	bool avail;
 
 	poll_wait(file, &reader->device->wait, wait);
@@ -167,9 +180,9 @@ static __poll_t roccat_poll(struct file *file, poll_table *wait)
 	if (!roccat_device_available(reader->device))
 		return EPOLLERR | EPOLLHUP;
 
-	mutex_lock(&reader->device->cbuf_lock);
+	spin_lock_irqsave(&reader->device->cbuf_lock, flags);
 	avail = (reader->cbuf_start != reader->device->cbuf_end);
-	mutex_unlock(&reader->device->cbuf_lock);
+	spin_unlock_irqrestore(&reader->device->cbuf_lock, flags);
 
 	return avail ? EPOLLIN | EPOLLRDNORM : 0;
 }
@@ -179,6 +192,7 @@ static int roccat_open(struct inode *inode, struct file *file)
 	unsigned int minor = iminor(inode);
 	struct roccat_reader *reader;
 	struct roccat_device *device;
+	unsigned long flags;
 	int error = 0;
 
 	reader = kzalloc_obj(struct roccat_reader);
@@ -195,34 +209,32 @@ static int roccat_open(struct inode *inode, struct file *file)
 		goto exit_err_devices;
 	}
 
-	mutex_lock(&device->readers_lock);
-
 	if (!device->open++) {
 		/* power on device on adding first reader */
 		error = hid_hw_power(device->hid, PM_HINT_FULLON);
 		if (error < 0) {
 			--device->open;
-			goto exit_err_readers;
+			goto exit_err_devices;
 		}
 
 		error = hid_hw_open(device->hid);
 		if (error < 0) {
 			hid_hw_power(device->hid, PM_HINT_NORMAL);
 			--device->open;
-			goto exit_err_readers;
+			goto exit_err_devices;
 		}
 		kref_get(&device->ref);
 	}
 
 	reader->device = device;
+	spin_lock_irqsave(&device->cbuf_lock, flags);
 	/* new reader doesn't get old events */
 	reader->cbuf_start = device->cbuf_end;
-
 	list_add_tail(&reader->node, &device->readers);
+	spin_unlock_irqrestore(&device->cbuf_lock, flags);
+
 	file->private_data = reader;
 
-exit_err_readers:
-	mutex_unlock(&device->readers_lock);
 exit_err_devices:
 	mutex_unlock(&devices_lock);
 	if (error)
@@ -234,13 +246,14 @@ static int roccat_release(struct inode *inode, struct file *file)
 {
 	struct roccat_reader *reader = file->private_data;
 	struct roccat_device *device = reader->device;
+	unsigned long flags;
 
 	if (WARN_ON(!device))
 		return -ENODEV;
 
-	mutex_lock(&device->readers_lock);
+	spin_lock_irqsave(&device->cbuf_lock, flags);
 	list_del(&reader->node);
-	mutex_unlock(&device->readers_lock);
+	spin_unlock_irqrestore(&device->cbuf_lock, flags);
 	kfree(reader);
 
 	mutex_lock(&devices_lock);
@@ -273,7 +286,8 @@ int roccat_report_event(int minor, u8 const *data)
 	struct roccat_device *device;
 	struct roccat_reader *reader;
 	struct roccat_report *report;
-	uint8_t *new_value;
+	u8 *new_value, *old_value;
+	unsigned long flags;
 
 	device = devices[minor];
 
@@ -281,14 +295,10 @@ int roccat_report_event(int minor, u8 const *data)
 	if (!new_value)
 		return -ENOMEM;
 
-	mutex_lock(&device->readers_lock);
-	mutex_lock(&device->cbuf_lock);
+	spin_lock_irqsave(&device->cbuf_lock, flags);
 
 	report = &device->cbuf[device->cbuf_end];
-
-	/* passing NULL is safe */
-	kfree(report->value);
-
+	old_value = report->value;
 	report->value = new_value;
 	device->cbuf_end = (device->cbuf_end + 1) % ROCCAT_CBUF_SIZE;
 
@@ -303,8 +313,10 @@ int roccat_report_event(int minor, u8 const *data)
 			reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
 	}
 
-	mutex_unlock(&device->cbuf_lock);
-	mutex_unlock(&device->readers_lock);
+	spin_unlock_irqrestore(&device->cbuf_lock, flags);
+
+	/* passing NULL is safe */
+	kfree(old_value);
 
 	wake_up_interruptible(&device->wait);
 	return 0;
@@ -361,8 +373,7 @@ int roccat_connect(const struct class *klass, struct hid_device *hid, int report
 
 	init_waitqueue_head(&device->wait);
 	INIT_LIST_HEAD(&device->readers);
-	mutex_init(&device->readers_lock);
-	mutex_init(&device->cbuf_lock);
+	spin_lock_init(&device->cbuf_lock);
 	kref_init(&device->ref);
 	device->minor = minor;
 	device->hid = hid;
-- 
2.98.0

