Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067850;
	b=Pxkr91ktA+QKi5iV/TYm9D5ofaggbK/88AEj/BmjLB/pNljfVfTvZ3NFuFBEHof9eUyi
	 eJA6tBYcf6EEGXNardLUmLgN330bWtxDePWc6CTiC981BXFmNbtbLMnDlQWa0FgF55ftT
	 tQnUllvjn3tJsYAjB9YAiUEal1U8NvRZSiyqUYx72AJNsKapsqBqDLHdYDXtA1tSdjVSl
	 BqQLbcfw5mmM84f4zefnsp9hWPsTEyGU86OyLw9Ao8ByY6AqSW02UKo5Y33IAhoWYp9eh
	 2FJKK4Da9EiY2uIyqj7+p706kDJckWUPP2rkvN48M3YlrEkbJyJydZPGn+XohxxMJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067850;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=DEyZHXCRkE6vRWwac0oPdkafViSwQsDqluei1tNNphk=;
	b=MtuOfE8t0vrVxBJxk0u9Ktb4jOj+KgWuBZvfOMowFDZFfntrKyjg8GfSe7ZP/r063L2z
	 6qPu6awSJTlOblodbv+wgDK9xGT0H5oFHwg93kG/596zilTgHy+L6rDlRnscEYz1fl72E
	 5EA3o9CoS/wqzZU4dsggItpG2wCkQYOKbfH0f2xnU7Cv3sg0BP8aFYZZ0ucIjatXqyoG0
	 Jjo91UgqmzmuJFZyjBqr9ylYNerRli3Gspe+6U2ZYyfsUZlQSmIvzLs53zGTWcgWQ+6ZW
	 /LLF+jIOeK7KubYc5KuiIZNLjDRWc0Jafi8FF5zrWJWNngbAdeBuj45DLUXBUQMBO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SNZu9K7R;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5451B606A31D;
	Sat, 12 Dec 2026 09:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5451B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SNZu9K7R
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9818f;
	Sat, 12 Dec 2026 17:30:46 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: appletouch: cancel work before disconnecting the device
Date: Sat, 12 Dec 2026 17:30:45 +0800
Message-Id: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2699732f403a1kunm86e1a15a1112c5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0pCVkMfTU5CGE5NTE0fQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SNZu9K7RXr70FZ5bIuWAXcXCMyG55ak9I2P3on3B0d6+kMgkUqMBxWXb4R0lsrUkq4tSmP8LVOik6FZ30njdK26wuUXHRuwdzDi9UN6XylLD0ZWdJos+raxaFO/5OdogncAeY4WacYHgsQO5EFzyTLbuYK6e44a3iAbiPs98g94=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=DEyZHXCRkE6vRWwac0oPdkafViSwQsDqluei1tNNphk=;
	h=date:mime-version:subject:message-id:from;

atp_disconnect() kills the URB, unregisters the input device, frees the
coherent buffer and the URB, and then kfree()s struct atp without cancelling
dev->work first.  atp_complete_geyser_3_4() queues that work item after ten
consecutive idle packets; atp_reinit() runs atp_geyser_init(), which sends two
class control requests with a 5 s timeout each, and then re-submits the URB.
If the interface is unbound while the work item is still inside one of those
control transfers, the teardown frees struct atp underneath it; when the
transfer finally times out, atp_geyser_init() dereferences dev->intf for its
error message and atp_reinit() re-submits the already freed dev->urb.

On the normal close path this cannot happen: input_unregister_device() makes
the input core call atp_close() through input_close_device(), and atp_close()
does usb_kill_urb() followed by cancel_work_sync().  That call is skipped when
the input device is inhibited, so with dev->inhibited set the teardown frees
struct atp while the work item is still active.

The report below was captured on 7.4-rc6 with a synthetic USB device model
(dummy_hcd plus raw-gadget, Geyser 3 IDs) and an unmodified appletouch module.
KASAN names the read of the freed dev->intf in atp_geyser_init(); the work
item was queued by atp_complete_geyser_3_4() and freed by atp_disconnect().
A moment later the work item also re-submits the freed dev->urb and trips the
"URB submitted while active" warning.

Call cancel_work_sync(&dev->work) after usb_kill_urb() and before struct atp
is freed.  This is the order atp_close() already uses.  usb_kill_urb() removes
the only source of new work items: the work is queued only from the URB
completion callback, and the work item never re-queues itself.
cancel_work_sync() then waits for a work item that is already running, so
atp_geyser_init() finishes while dev, dev->intf and dev->urb are still valid.
usb_unbind_interface() disables the interface endpoints before calling
disconnect(), so the re-submission attempted by atp_reinit() fails with
-ENOENT and cannot leave an active URB behind.  The added call cannot
deadlock: atp_disconnect() does not hold the input device mutex.

Fixes: f7214ff4e824 ("[PATCH] USB: add apple usb touchpad driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y,
CONFIG_DEBUG_OBJECTS=y, CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_DEBUG_SHIRQ=y)
with a synthetic USB device model: without this change the use-after-free
reproduces 3/3 times; with it the same sequence produces no KASAN report in
the fixed-group run (1/1) and in two additional runs of the same patch built
out of tree (2/2).  The freeing path is reachable when the input device is
inhibited before the USB interface is unbound; the test writes the input
device's "inhibited" attribute first.  With CONFIG_DEBUG_OBJECTS_WORK,
debugobjects cancels a pending work_struct when its containing object is
freed, so the report below is the running-work form, with the work item
blocked in usb_control_msg().  A reproducer is available privately on request.

[   16.767847] BUG: KASAN: slab-use-after-free in atp_geyser_init+0xe7/0x230 [appletouch]
[   16.767870] Read of size 8 at addr ffff888008bfb048 by task kworker/0:1/12
[   16.767940] Workqueue: events atp_reinit [appletouch]
...
[   16.768079]  atp_geyser_init+0xe7/0x230 [appletouch]
[   16.768094]  atp_reinit+0x23/0x90 [appletouch]
[   16.768108]  process_one_work+0x5a2/0xcf0
...
[   16.768335] Allocated by task 32:
[   16.768379]  atp_probe+0xdf/0x840 [appletouch]
...
[   16.768655] Freed by task 73:
[   16.768704]  atp_disconnect+0xdf/0x100 [appletouch]
[   16.768716]  usb_unbind_interface+0xf8/0x420
[   16.768737]  unbind_store+0xac/0xb0
...
[   16.768797] Last potentially related work creation:
[   16.768848]  atp_complete_geyser_3_4+0x8b3/0x8d0 [appletouch]
...
[   16.769382] URB 00000000b1a370d9 submitted while active
[   16.769388] WARNING: drivers/usb/core/urb.c:387 at usb_submit_urb+0x889/0x8c0, CPU#0: kworker/0:1/12
...
[   16.865644] usb 1-1:1.0: atp_reinit: usb_submit_urb failed with error -16

 drivers/input/mouse/appletouch.c |    1 +
 1 file changed, 1 insertion(+)
diff --git a/drivers/input/mouse/appletouch.c b/drivers/input/mouse/appletouch.c
--- a/drivers/input/mouse/appletouch.c
+++ b/drivers/input/mouse/appletouch.c
@@ -934,6 +934,7 @@
 	usb_set_intfdata(iface, NULL);
 	if (dev) {
 		usb_kill_urb(dev->urb);
+		cancel_work_sync(&dev->work);
 		input_unregister_device(dev->input);
 		usb_free_coherent(dev->udev, dev->info->datalen,
 				  dev->data, dev->urb->transfer_dma);
-- 
2.34.1
