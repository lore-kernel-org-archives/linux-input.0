Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171534;
	b=MgWpg+nPTy2+jb9b8tKAJnrZYcmEnQPVI1khEvkQh7Wut6o6zLTZidwfOPBeRy9MnJEu
	 3shO87Fo9es9Hh169uS2lSCF3C8mxR3ncIKLoXWdXKU2aq11Xs0dQYOV6bbu2zbkwmHmC
	 T9eJxcOopxFWH0xfdO3yTO5YRbLXri2efJqUyjpG2lio1gR7zC1MztKPTIjI4L8HMyQV5
	 6a/FLgj4FAG13/2fYICakbDCmiNij+Od0eYcM4Y72WAa1Xy9cxo98qf/tBkgLxm9dLABJ
	 k2oP1laj1SJvo41JeCmK6k4vSVOHLQcn3BXiZRTSsUNf0Q1sX1GrnDliNCWuFAjGh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171534;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Uv4VvTaoySv8pzm9F3STp5H++cwJvzXWyXypKpPv/R4=;
	b=M2XHAOYOSQ5UwaJxUtHdvjtpt0xh1hxxPWMEcqGD2QXFXJmbv8zk8Le7L/Kfw2PzhR4P
	 4Rr8f07EsGfAYVOqlpC2gRfwp5ZoI9/+HNETihDjPnBRs19f6CyWOGSUpXLaytKaxTgio
	 Rh9qnCAAYQWdDe7T66RtRKPVQyhUQpc6fSmNR67l+E+4nMZHdNxo+g/eSXmPRKr+Jr/bf
	 P2qyntwWmrC0pR4ZQM1OCEE8g77xnSLxaOaT8+0FDROCkifjt6UPFUz4XOJ1uv/Qd1a8X
	 L7MVzMbTBLWU5uZVQRmCO7uyU6jU4m4QRlDPDJhZfnom+SZ/QyMZnC4PeIqg0j/ObTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LsrWxgJj;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6748D606A31D;
	Sun, 13 Dec 2026 14:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6748D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LsrWxgJj
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb1e576;
	Sun, 13 Dec 2026 22:18:48 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] Input: appletouch: cancel work after input_unregister_device
Date: Sun, 13 Dec 2026 22:18:45 +0800
Message-Id: <20261213141845.3543691-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>
References: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26fc5426c03a1kunm6a6e458915c89c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0oeVhlITExNSB1NHhpDTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=LsrWxgJjB0QbB++SbK4adNrZLlqNybctAUa5Gl9ONgi+SYh8xhxx3bx+CBpYkKIASXeueI0zQrXQuDQoLpVKzEzrTyUWClMtUo3M4+UzG9Bf/q9j/Wr20bCI/PP+cIttFghnvrvk8cQjpEEXbXBvhYla0XG32gd7mlgcJWAEf78=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Uv4VvTaoySv8pzm9F3STp5H++cwJvzXWyXypKpPv/R4=;
	h=date:mime-version:subject:message-id:from;

atp_disconnect() kills the URB, unregisters the input device and then
frees the coherent buffer, the URB and struct atp without cancelling
dev->work. atp_complete_geyser_3_4() queues that work item after ten
consecutive idle packets; atp_reinit() runs atp_geyser_init(), which sends
two class control requests with a 5 s timeout each, and then re-submits
the URB. If the interface is unbound while the work item is still inside
one of those control transfers, the teardown frees struct atp underneath
it; when the transfer finally times out, atp_geyser_init() dereferences
dev->intf for its error message and atp_reinit() re-submits the already
freed dev->urb.

atp_close() is called through input_unregister_device() when the input
device was open and not inhibited, and its usb_kill_urb() +
cancel_work_sync() pair keeps struct atp alive until the work item
returns; that is why the use-after-free is only seen when dev->inhibited
is set and the close callback is skipped. atp_close() is not a complete
barrier either - usb_kill_urb() runs before cancel_work_sync(), so a
running atp_reinit() can re-submit the URB after the kill - but that is a
pre-existing issue in the close path and does not free the object under
the work item.

Call cancel_work_sync() after input_unregister_device() and before struct
atp is freed. usb_unbind_interface() disables the interface endpoints
before calling ->disconnect(), so the re-submission attempted by
atp_reinit() fails with -ENOENT and cannot leave an active URB behind.
input_unregister_device() only unregisters the input device: dev->intf,
dev->urb and struct atp stay valid until atp_disconnect() returns, and
atp_reinit() does not use dev->input, so waiting for the work item after
the input device is gone is safe. Unregistering first also sets
dev->going_away before the wait, which makes a concurrent atp_open() fail
instead of submitting the URB while atp_reinit() is still running;
cancelling before input_unregister_device() would leave that window open
for the whole length of the 5 s control transfer.

The added call cannot deadlock: atp_disconnect() does not hold the input
device mutex, and atp_reinit() takes neither that mutex nor any lock held
by atp_disconnect().

Fixes: 5a6eb676d3bc ("Input: appletouch - improve powersaving for Geyser3 devices")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
 - Move cancel_work_sync() after input_unregister_device().  While waiting
   for a running atp_reinit(), the input device was still registered and
   dev->going_away was still clear, so a concurrent atp_open() could submit
   dev->urb at the same time atp_reinit() re-submitted it.  Unregistering
   first closes that window.
 - Describe the normal close path accurately: atp_close() itself uses the
   same usb_kill_urb()/cancel_work_sync() order and can race with a running
   atp_reinit(); it only guarantees that struct atp is not freed under the
   work item.
 - Point Fixes: at 5a6eb676d3bc, which introduced dev->work and atp_reinit();
   f7214ff4e824 (the original driver) has no work item.

Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y,
CONFIG_DEBUG_OBJECTS=y, CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_DEBUG_SHIRQ=y)
with a synthetic USB device model (dummy_hcd plus raw-gadget, Geyser 3 IDs)
and the patched module built out of tree.  Without the change the
use-after-free reproduces 3/3 times.  With this version the same sequence
produces no KASAN report and no WARN in 2/2 runs; the log shows the unbind
blocking in cancel_work_sync() until the running atp_reinit() returns from
the stalled control transfer and fails its re-submission with -ENOENT, which
is the expected new ordering.  The concurrent atp_open() window that the
reordering closes is not sampled dynamically; it is reviewed only.  A
reproducer is available privately on request.

[   16.767847] BUG: KASAN: slab-use-after-free in atp_geyser_init+0xe7/0x230 [appletouch]
[   16.767940] Workqueue: events atp_reinit [appletouch]
[   16.768094]  atp_reinit+0x23/0x90 [appletouch]
[   16.768655] Freed by task 73:
[   16.768704]  atp_disconnect+0xdf/0x100 [appletouch]
[   16.769382] URB 00000000b1a370d9 submitted while active
[   16.865644] usb 1-1:1.0: atp_reinit: usb_submit_urb failed with error -16

drivers/input/mouse/appletouch.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/mouse/appletouch.c b/drivers/input/mouse/appletouch.c
index eebeb57..23225ab 100644
--- a/drivers/input/mouse/appletouch.c
+++ b/drivers/input/mouse/appletouch.c
@@ -935,6 +935,7 @@ static void atp_disconnect(struct usb_interface *iface)
 	if (dev) {
 		usb_kill_urb(dev->urb);
 		input_unregister_device(dev->input);
+		cancel_work_sync(&dev->work);
 		usb_free_coherent(dev->udev, dev->info->datalen,
 				  dev->data, dev->urb->transfer_dma);
 		usb_free_urb(dev->urb);
-- 
2.34.1
