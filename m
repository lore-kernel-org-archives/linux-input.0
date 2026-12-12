Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073769;
	b=ECZwVCpdW9ysH9ZnZBnFJ8BswY6WJ9XMdLGyX2aQvXZR7YP03pf5OM8c2mROJIDc5d1D
	 dx10UaCNPD6Sp0LMaLpH2aEVgJjpArsT01yA2EwZLWPQ3uIaKuIpXEQ6Vvr7hKPoenhvV
	 9YwxdfVI8kGNMnabnCfXirYNK7Lr8V4/DfeHuC44q7EwgNgH0Xq0271GvdkmSVDjLdtVe
	 /WlJ/Nu0oM0PhO0xWOvAsYidcLoO6MyGTH8Hl8nzP8DXDBj8IE3wz1nffmm1USzfZUXg4
	 weJXH52vTYl51udsqAQwmTCkJOa/a4RaQ5V92kpAkF3kDq3NQTWwWG3s3rbQ0kHWzcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MORulip/yGlKRdiQMWcH6vz4xziGmrx8J0hZqLRn9kA=;
	b=cv8vI/MM4XwVp1DrBsYBWO/6LDdH9rNgmL4s77qzgu4cB9lq+XwsRNl05b8iADBQdo/f
	 U2lcx24MDrGO4Fsi+1NWvW0WdoEfBESlD6LTxEju1nBaBxzCRN3lPpMicCfx07kxoNBDL
	 q3dMdXQ+oxRp6XOrqhqlV7pLasKD2WMvxG1FX7O95PmZ//wHXO1tsvM2LXPpxRQqAFsJg
	 eWyax7MxY/gUvpIDGr1j0C9FuG5XuazjZeqINgspkcgG3QAspUD7HWdj/tPFG3lrQE7re
	 p6lWMB4pL7IXqFIb9PlYnDUPGl0ZlLIsAfWv0w4YwIAPmJcxRgeGK4h5uuALcxoVPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cu+iRTOt;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55639606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 11:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55639606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cu+iRTOt
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so1509669eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 03:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073768; x=1797678568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MORulip/yGlKRdiQMWcH6vz4xziGmrx8J0hZqLRn9kA=;
        b=Cu+iRTOtVFDFCS1wjmUWLCVUHSrHS6CUoZVSKRz5rLT8EUYtxWg+Nc32tdR0l9BiCw
         Y6w9+5O1n8RU4m2sfODXlkd9CH4Hf3IBEfflvH/CTEgWmky2wjtvQzfyLqzdJRSYqOHG
         46lFDeHdSqmgHxfNHDdrBWrcHX2byTy+7NfM9STUzxm0rLyRdPBNKO0T7dd1uaeNocz3
         4JUHkUbIO3ptDq2Pt5IUoo/c+tAhPUlvXXxGlrQ0O1SXERfBS8j5RAKahMrXiUm2Ucj5
         VdlSQDm9p24rkxbBqpq/Hb12KV9P71DKQEV8kde9aZV2hQvcRC2uFZTeKuOCmhaDaKIL
         +RAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073768; x=1797678568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MORulip/yGlKRdiQMWcH6vz4xziGmrx8J0hZqLRn9kA=;
        b=vSK6HCalV6W09Bds1t3vzm790OududFtTbUiUHxaxm1A+aJ/CBkoY++e+lsoxyAyJU
         TI1h8wTox5edpbIETPugnM0njZG+oIkCWO+A/6Gd6PERfg0ezpSyoVTF6aMRB8iGjfvh
         taBC4dvC8BHuvMrnbg1B7X2IloGNVgBzaphXkr6lwjxhcEyP4ssRxe3CmCZCCKclepBH
         nI9WvQzqkFHTIvsXJ/T0osffHXijj/gxikBJt9wrJngfNRxfU+LXlbkY29Je8bKGoCEr
         YRDT6/o+QHcqc+yYlviiIjpw/bYh9xKoeiKJMwBMcQfVR9+ePFDudwxlZ/431FavvFOC
         JzsQ==
X-Forwarded-Encrypted: i=1; AL+hErFyzqtDo4ucKh7n2UxFx4zwnKYVSptHbFVuiCNSD8DSg0U63ri7bqN7P6uq6lBINfNRz2W2VYZAB7d2FA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gkbw7PNuHJXXZ7qOSUzc4AS4bqovYpQRlVj/x+d9SH/BeZva0
	SuU2DxT7HKl+m1YN43DjRt9vQFhRvZYPC/mAa2yrVU9sK52UtFdVOqxA
X-Gm-Gg: AZFdTZe6UIjYmYoosqTvhw2N5V7Nvx/dCqeYVDnrGxlgNeG/9rukj+0qrardpzl4LHV
	55tyMP+eIlgSWACVLDh0hPamSdECAhUM/5EojQCudZSJeTVpo3wbeGf31qhUdE3V/2mGk8y/KGE
	6AGQIjre6x3XKHOfg8k/N+MH7q3FjC0w9AaGkiqzWecKYpHGJeikIKOh5kkc2pELnKSHSt2s2CK
	WWY7EfUhs2EH48vHIjtccceYTzOd1Hr7vkN2PuvfzRaFVCHChAbJEj5c0FqFEy8yBBmLFOpOhZ2
	DKWBSWaCy/KhhJshodTHAV9iojC2WulJEJ5Pfl7OcB7t3WUj2t+r01qxZ65vA6WBv0UxebDIWMa
	qrp0hRsXQsyH5k5rSTnk03ueSgKgKlKFGKwkLuGxw+C50/u3iLKKk66v/9+zBpZgjx9TEufkAfj
	uCi7Dz0hdfYWRHfm6nzV0FN3xnBF637wukJdAG2uPZPSqnNGT19lT/lY0FcB1uc4JSSv0HIdKbV
	Pa3k/2oCHgaUawd+8RbLS+8xlv9R8Jd3RGLADD0APQFRn66ei8ekucRzG+GtwhKqi37d2msNuZj
	v2HgQyAJV6Khyzuh4xyn0l4JS+cvc+5AfQJ8mGLlP8B77wVjiRIEVXqc8MNIjY+a32kRvDErx57
	CMZSTglNoTjgTykI4sZfh0RFIM/U=
X-Received: by 2002:a05:701a:cc03:10b0:1b5:ea0c:15eb with SMTP id a92af1059eb24-1b621657455mr1143128c88.7.1797073768232;
        Sat, 12 Dec 2026 03:09:28 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-56-10-170-118.ap-southeast-1.compute.amazonaws.com. [56.10.170.118])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm4658426c88.7.2026.12.12.03.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:09:27 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Danilo Krummrich <danilokrummrich@dk-develop.de>,
	Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-input@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] Input: ps2-gpio - Defer serio interrupt delivery
Date: Sat, 12 Dec 2026 19:09:17 +0800
Message-ID: <20261212110917.99844-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The PS/2 GPIO bit-banging driver requests its IRQ with IRQF_NO_THREAD to
keep sampling the clock and data lines in hardirq context.  After a
complete RX byte, ps2_gpio_irq_rx() immediately calls serio_interrupt().
That helper takes serio->lock, which is a sleeping spinlock_t on
PREEMPT_RT, and invokes the bound serio driver callback while holding
it.  Such a callback can continue into the input core; for example, an
AT keyboard reaches ps2_interrupt() -> atkbd_receive_byte() ->
input_event(), and input_event() takes input_dev->event_lock, which is
also a sleeping spinlock_t on PREEMPT_RT.  Therefore converting
serio->lock to a raw spinlock is not a safe driver-local fix.

Store completed RX byte/flag pairs in a small FIFO protected by a short
raw_spinlock_t critical section, and schedule the serio delivery into a
workqueue.  The workqueue drains events in order and calls
serio_interrupt() from task context.  GPIO sampling and protocol timing
remain in the hardirq handler, while only downstream serio delivery is
deferred.  ps2_gpio_close() waits for queued delivery after disabling
the IRQ so a port cannot unregister while the worker is running.

Fixes: 9ee0a0558819 ("Input: PS/2 gpio bit banging driver for serio bus")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/input/serio/ps2-gpio.c | 61 +++++++++++++++++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/drivers/input/serio/ps2-gpio.c b/drivers/input/serio/ps2-gpio.c
index eae491dda5b0..a8225615d5ba 100644
--- a/drivers/input/serio/ps2-gpio.c
+++ b/drivers/input/serio/ps2-gpio.c
@@ -7,6 +7,7 @@
 
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
+#include <linux/kfifo.h>
 #include <linux/module.h>
 #include <linux/serio.h>
 #include <linux/slab.h>
@@ -44,6 +45,13 @@
 
 #define PS2_CMD_RESEND		0xfe
 
+#define PS2_GPIO_RX_FIFO_SIZE	16
+
+struct ps2_gpio_rx_event {
+	unsigned char byte;
+	unsigned char flags;
+};
+
 /*
  * The PS2 protocol specifies a clock frequency between 10kHz and 16.7kHz,
  * therefore the maximal interrupt interval should be 100us and the minimum
@@ -81,6 +89,10 @@ struct ps2_gpio_data {
 	struct {
 		unsigned char cnt;
 		unsigned char byte;
+		raw_spinlock_t lock;
+		DECLARE_KFIFO(events, struct ps2_gpio_rx_event,
+			      PS2_GPIO_RX_FIFO_SIZE);
+		struct work_struct work;
 	} rx;
 	struct {
 		unsigned char cnt;
@@ -110,6 +122,7 @@ static void ps2_gpio_close(struct serio *serio)
 
 	flush_delayed_work(&drvdata->tx.work);
 	disable_irq(drvdata->irq);
+	cancel_work_sync(&drvdata->rx.work);
 }
 
 static int __ps2_gpio_write(struct serio *serio, unsigned char val)
@@ -159,6 +172,49 @@ static void ps2_gpio_tx_work_fn(struct work_struct *work)
 	gpiod_direction_input(drvdata->gpio_clk);
 }
 
+static void ps2_gpio_rx_work_fn(struct work_struct *work)
+{
+	struct ps2_gpio_data *drvdata = container_of(work,
+						     struct ps2_gpio_data,
+						     rx.work);
+	struct ps2_gpio_rx_event event;
+	unsigned long irqflags;
+	bool have_event;
+
+	do {
+		raw_spin_lock_irqsave(&drvdata->rx.lock, irqflags);
+		have_event = kfifo_get(&drvdata->rx.events, &event);
+		raw_spin_unlock_irqrestore(&drvdata->rx.lock, irqflags);
+
+		if (!have_event)
+			break;
+
+		serio_interrupt(drvdata->serio, event.byte, event.flags);
+	} while (have_event);
+}
+
+static void ps2_gpio_rx_queue(struct ps2_gpio_data *drvdata,
+			      unsigned char byte, unsigned int flags)
+{
+	struct ps2_gpio_rx_event event = {
+		.byte = byte,
+		.flags = flags,
+	};
+	unsigned long irqflags;
+	bool queued;
+
+	raw_spin_lock_irqsave(&drvdata->rx.lock, irqflags);
+	queued = kfifo_put(&drvdata->rx.events, event);
+	raw_spin_unlock_irqrestore(&drvdata->rx.lock, irqflags);
+
+	if (!queued) {
+		dev_err(drvdata->dev, "RX: event queue overflow\n");
+		return;
+	}
+
+	schedule_work(&drvdata->rx.work);
+}
+
 static irqreturn_t ps2_gpio_irq_rx(struct ps2_gpio_data *drvdata)
 {
 	unsigned char byte, cnt;
@@ -244,7 +300,7 @@ static irqreturn_t ps2_gpio_irq_rx(struct ps2_gpio_data *drvdata)
 				break;
 		}
 
-		serio_interrupt(drvdata->serio, byte, rxflags);
+		ps2_gpio_rx_queue(drvdata, byte, rxflags);
 		dev_dbg(drvdata->dev, "RX: sending byte 0x%x\n", byte);
 
 		cnt = byte = 0;
@@ -461,6 +517,9 @@ static int ps2_gpio_probe(struct platform_device *pdev)
 	drvdata->tx.cnt = 1;
 
 	INIT_DELAYED_WORK(&drvdata->tx.work, ps2_gpio_tx_work_fn);
+	raw_spin_lock_init(&drvdata->rx.lock);
+	INIT_KFIFO(drvdata->rx.events);
+	INIT_WORK(&drvdata->rx.work, ps2_gpio_rx_work_fn);
 	init_completion(&drvdata->tx.complete);
 	mutex_init(&drvdata->tx.mutex);
 
-- 
2.43.0

