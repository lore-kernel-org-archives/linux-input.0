Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968237;
	b=esYpHC5YmZHrX+mx34EeRULQnDeojJNxDHjfSgD3gNFXvVyIx0cZF/tL7CschuRCoPXL
	 ++XKHInx52mpYUokQ+Gq5kTmHZhyBcDEOeC0tdabFLwMtIkbvY++Ql0MwNqOotWSkpaTa
	 ertXaej4v2dEBDM7ggJU+gKbiQvg0In3hZ/V3DPWR4I33VCBA8kWIuuPLd1QQfyMEpf28
	 wkxufmxNlfVm+t9c3PAqFW8Nk4SL/nIVWZZXLiRgbglxehxPOkHYbeGsjlxJvWUo/tGFw
	 g6eICzzD3tq5XToTh4ySqmxwxgs5vpMV+ZN5kh8GpuVI0jNlU1Bp1NUqkUXVlKKlMPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968237;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Mg2GEB6lwGh0HTlFFgQYYlBjvc5OiqnGMWNzBBLWLoU=;
	b=ySpGLJkIyU46yQRMohdVXvRcGzVB9IdqpTmcIIFK4efCR1k8dzqQ7ngZEIq2J+vmW4um
	 yoxOBNTFdOch60tpQU9Bmf6+qVIcajVLKE0p7zGuzT7t+M5N26emlJjuHSzf4nPnPnk91
	 wZ++Y5d4kBPhHGSDH4zucIeTul+IRjqy96wC8qb9eimicBYQs1uJNSoQOmSyDnlr0nPlh
	 6MKXTZn3oaq6FJbyDwkYQd07eNd/r9nk3D7Cgiev0IGRmiWBtX4fXBWE7VfdG3TIpOSqY
	 DoYYKqw8N29hJCOzvZjPEVIOcR25FxsKTon0d1uvmcJaljdRfN5lpJvCaPtj8r0yg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibxbdPBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8006606A6A2;
	Tue, 22 Dec 2026 19:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibxbdPBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350B91F000D9;
	Tue, 22 Dec 2026 19:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968237;
	bh=Mg2GEB6lwGh0HTlFFgQYYlBjvc5OiqnGMWNzBBLWLoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ibxbdPBw13H6LPDCnZmw9CXXXkvvAHige1+vs337RcXDFBU58rUeQCwyq9CRGfZER
	 d73fLEVkeJN27j0zLjsDSpBAH9APmhyfmF5sxZmo9f6Cg4iViy3TO7Ak6JFgFnDNR2
	 R8VtMVQxuJL4J198Rf5ssOoRB29ysEvwDICX8PU07qm4mp1EuVOQ9bEBTJ8It4BAJ8
	 YzmIO5ekeoyyzBge73sKA0xbVtubT4GnmhhQ/RAhT9m/tUAPQDAFEWYnrUwBogq4bo
	 rWpm9y51hZEFc/B4UAIwAFRZQYg6XjLJSA6BcsCYiorewVWuKCbWL4l+uq9m5tQvvN
	 VdPmKQiOJbsXw==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:09 +0100
Subject: [PATCH 18/20] HID: bpf: protect the device event buffer with
 hdev->bpf.srcu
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-18-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>, 
 Sechang Lim <rhkrqnwk98@gmail.com>, Xiang Mei <xmei5@asu.edu>, 
 Yassine Ouamer <yassine.ouamer@proton.me>, linux-kernel@vger.kernel.org, 
 linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=14950;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=k7lRcZPR1Y2w2Gr/KRgvjVVdRn2eurOOpNY3+Z4lp7U=;
 b=u4Sd/+EsXrWRhukytgRquRpSO4FkyPFU06nHDPWEMavx/pBrSNZrRKuTUOW3TMFaQ1ELA57Bj
 h1/TR3nE0vLB/PlyqmGdcb1aDhqqmk+PHX30lfBAGWan0UmalJ1FSx6
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

hdev->bpf.device_data, the buffer the hid_device_event programs work
on, is read when dispatching a device event, under driver_input_lock.
But hid_bpf_reg() also allocates it under prog_list_lock, walking the
reports an unbind may be freeing, or allocating ZERO_SIZE_PTR when the
device has no reports yet, and the reader relies on the acquire/release
ordering of commit ff492a050bf4 ("HID: bpf: fix lockless race on
device_data allocation").

Make the buffer and its size one RCU pointer, read under hdev->bpf.srcu,
which __hid_input_report() keeps, through hid_bpf_event_begin() and
hid_bpf_event_end(), until it is done with the report. The buffer lives
while the device is started, when the reports are valid:
hid_bpf_start_device() allocates it when hid_device_event programs are
attached, hid_bpf_reg() when it attaches one to a started device, and
hid_bpf_stop_device() or the last such program going away frees it once
the readers are done. Taking driver_input_lock instead would drop the
device events coming meanwhile. A device without reports gets no buffer,
and its events go through unchanged.

Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Reported-by: Xiang Mei <xmei5@asu.edu>
Closes: https://lore.kernel.org/r/20261130220315.659533-3-xmei5@asu.edu
Reported-by: Yassine Ouamer <yassine.ouamer@proton.me>
Closes: https://lore.kernel.org/r/20261204-hid-bpf-event-buffer-v2-1-188e8e960231@proton.me
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c   | 105 +++++++++++++++++++++--------------
 drivers/hid/bpf/hid_bpf_dispatch.h   |   8 ++-
 drivers/hid/bpf/hid_bpf_struct_ops.c |  64 ++++++++++++++-------
 drivers/hid/hid-core.c               |   5 +-
 include/linux/hid_bpf.h              |  14 +++--
 5 files changed, 127 insertions(+), 69 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 56e3825931dd..f8d14969b627 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -29,10 +29,9 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 			      size_t *buf_size, u32 *size, int interrupt, u64 source,
 			      bool from_bpf)
 {
+	struct hid_bpf_event_data *event_data;
 	struct hid_bpf_ctx_kern ctx_kern;
 	struct hid_bpf_ops *e;
-	u8 *device_data;
-	u32 allocated_data;
 	int ret;
 
 	if (type >= HID_REPORT_TYPES)
@@ -43,36 +42,30 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 	if (unlikely(hdev->bpf.destroyed))
 		return ERR_PTR(-ENODEV);
 
-	/*
-	 * No program has been attached yet. Pairs with smp_store_release()
-	 * in __hid_bpf_allocate_data().
-	 */
-	device_data = smp_load_acquire(&hdev->bpf.device_data);
-	if (!device_data)
+	event_data = srcu_dereference(hdev->bpf.event_data, &hdev->bpf.srcu);
+	if (!event_data)
 		return data;
 
-	allocated_data = READ_ONCE(hdev->bpf.allocated_data);
-
 	/*
 	 * A device may send a report longer than its report descriptor
 	 * declares, and so longer than the buffer: the programs get what
 	 * fits, which holds the longest report the descriptor declares.
 	 * Cut *size itself: a program leaving ctx->size at 0 keeps it.
 	 */
-	*size = min(*size, allocated_data);
+	*size = min(*size, event_data->size);
 
 	ctx_kern = (struct hid_bpf_ctx_kern){
 		.ctx = {
 			.hid = hdev,
-			.allocated_size = allocated_data,
+			.allocated_size = event_data->size,
 			.size = *size,
 		},
-		.data = device_data,
+		.data = event_data->data,
 		.from_bpf = from_bpf,
 		.from_device_event = true,
 	};
 
-	memset(ctx_kern.data, 0, allocated_data);
+	memset(ctx_kern.data, 0, event_data->size);
 	memcpy(ctx_kern.data, data, *size);
 
 	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
@@ -100,6 +93,19 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 }
 EXPORT_SYMBOL_GPL(dispatch_hid_bpf_device_event);
 
+/* the buffer returned by dispatch_hid_bpf_device_event() stays valid until hid_bpf_event_end() */
+int hid_bpf_event_begin(struct hid_device *hdev)
+{
+	return srcu_read_lock(&hdev->bpf.srcu);
+}
+EXPORT_SYMBOL_GPL(hid_bpf_event_begin);
+
+void hid_bpf_event_end(struct hid_device *hdev, int idx)
+{
+	srcu_read_unlock(&hdev->bpf.srcu, idx);
+}
+EXPORT_SYMBOL_GPL(hid_bpf_event_end);
+
 int dispatch_hid_bpf_raw_requests(struct hid_device *hdev,
 				  unsigned char reportnum, u8 *buf,
 				  u32 size, enum hid_report_type rtype,
@@ -248,12 +254,15 @@ void hid_put_device(struct hid_device *hid)
 	put_device(&hid->dev);
 }
 
-static int __hid_bpf_allocate_data(struct hid_device *hdev, u8 **data, u32 *size)
+static int hid_bpf_allocate_event_data(struct hid_device *hdev)
 {
-	u8 *alloc_data;
+	struct hid_bpf_event_data *event_data;
 	unsigned int i, j, max_report_len = 0;
 	size_t alloc_size = 0;
 
+	if (rcu_access_pointer(hdev->bpf.event_data))
+		return 0;
+
 	/* compute the maximum report length for this device */
 	for (i = 0; i < HID_REPORT_TYPES; i++) {
 		struct hid_report_enum *report_enum = hdev->report_enum + i;
@@ -274,24 +283,41 @@ static int __hid_bpf_allocate_data(struct hid_device *hdev, u8 **data, u32 *size
 	 */
 	alloc_size = DIV_ROUND_UP(max_report_len, 64) * 64;
 
-	alloc_data = kzalloc(alloc_size, GFP_KERNEL);
-	if (!alloc_data)
+	if (!alloc_size)
+		return 0;
+
+	event_data = kzalloc(struct_size(event_data, data, alloc_size), GFP_KERNEL);
+	if (!event_data)
 		return -ENOMEM;
 
-	WRITE_ONCE(*size, alloc_size);
-	/* Pairs with smp_load_acquire() in dispatch_hid_bpf_device_event() */
-	smp_store_release(data, alloc_data);
+	event_data->size = alloc_size;
+
+	/* the device start and a registration may both get here */
+	if (cmpxchg(&hdev->bpf.event_data, NULL, RCU_INITIALIZER(event_data)))
+		kfree(event_data);
 
 	return 0;
 }
 
-int hid_bpf_allocate_event_data(struct hid_device *hdev)
+int hid_bpf_attach_event_data(struct hid_device *hdev)
 {
-	/* hdev->bpf.device_data is already allocated, abort */
-	if (hdev->bpf.device_data)
+	guard(srcu)(&hdev->bpf.srcu);
+	if (!READ_ONCE(hdev->bpf.started))
 		return 0;
 
-	return __hid_bpf_allocate_data(hdev, &hdev->bpf.device_data, &hdev->bpf.allocated_data);
+	return hid_bpf_allocate_event_data(hdev);
+}
+
+void hid_bpf_free_event_data(struct hid_device *hdev)
+{
+	struct hid_bpf_event_data *event_data;
+
+	event_data = unrcu_pointer(xchg(&hdev->bpf.event_data, RCU_INITIALIZER(NULL)));
+	if (!event_data)
+		return;
+
+	synchronize_srcu(&hdev->bpf.srcu);
+	kfree(event_data);
 }
 
 int hid_bpf_reconnect(struct hid_device *hdev)
@@ -652,27 +678,24 @@ static const struct btf_kfunc_id_set hid_bpf_syscall_kfunc_set = {
 
 int hid_bpf_start_device(struct hid_device *hdev)
 {
-	bool need_to_allocate = false;
 	struct hid_bpf_ops *e;
-	int idx;
 
 	WRITE_ONCE(hdev->bpf.started, true);
 
-	idx = srcu_read_lock(&hdev->bpf.srcu);
+	/*
+	 * hid_bpf_reg() adds the program then checks started: one of us sees
+	 * the other. Pairs with the synchronize_srcu() in hid_bpf_reg().
+	 */
+	smp_mb();
+
+	guard(srcu)(&hdev->bpf.srcu);
 	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
 				 srcu_read_lock_held(&hdev->bpf.srcu)) {
-		if (e->hid_device_event) {
-			need_to_allocate = true;
-			break;
-		}
+		if (e->hid_device_event)
+			return hid_bpf_allocate_event_data(hdev);
 	}
-	srcu_read_unlock(&hdev->bpf.srcu, idx);
 
-	/* only allocate BPF data if there are programs attached */
-	if (!need_to_allocate)
-		return 0;
-
-	return hid_bpf_allocate_event_data(hdev);
+	return 0;
 }
 EXPORT_SYMBOL_GPL(hid_bpf_start_device);
 
@@ -684,10 +707,7 @@ void hid_bpf_stop_device(struct hid_device *hdev)
 
 	WRITE_ONCE(hdev->bpf.started, false);
 	synchronize_srcu(&hdev->bpf.srcu);
-
-	kfree(hdev->bpf.device_data);
-	hdev->bpf.device_data = NULL;
-	hdev->bpf.allocated_data = 0;
+	hid_bpf_free_event_data(hdev);
 }
 EXPORT_SYMBOL_GPL(hid_bpf_stop_device);
 
@@ -716,6 +736,7 @@ EXPORT_SYMBOL_GPL(hid_bpf_device_init);
 /* A reference to hdev is enough to use hdev->bpf.srcu */
 void hid_bpf_device_free(struct hid_device *hdev)
 {
+	kfree(rcu_dereference_protected(hdev->bpf.event_data, 1));
 	cleanup_srcu_struct(&hdev->bpf.srcu);
 }
 EXPORT_SYMBOL_GPL(hid_bpf_device_free);
diff --git a/drivers/hid/bpf/hid_bpf_dispatch.h b/drivers/hid/bpf/hid_bpf_dispatch.h
index ceebda0459c5..0bb868957341 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.h
+++ b/drivers/hid/bpf/hid_bpf_dispatch.h
@@ -12,9 +12,15 @@ struct hid_bpf_ctx_kern {
 	bool from_device_event;
 };
 
+struct hid_bpf_event_data {
+	u32 size;
+	u8 data[];
+};
+
 struct hid_device *hid_get_device(unsigned int hid_id);
 void hid_put_device(struct hid_device *hid);
-int hid_bpf_allocate_event_data(struct hid_device *hdev);
+int hid_bpf_attach_event_data(struct hid_device *hdev);
+void hid_bpf_free_event_data(struct hid_device *hdev);
 void __hid_bpf_ops_destroy_device(struct hid_device *hdev);
 int hid_bpf_reconnect(struct hid_device *hdev);
 
diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
index 00a7c48f1380..c036a5725d8a 100644
--- a/drivers/hid/bpf/hid_bpf_struct_ops.c
+++ b/drivers/hid/bpf/hid_bpf_struct_ops.c
@@ -183,6 +183,38 @@ static int hid_bpf_ops_init_member(const struct btf_type *t,
 	return 0;
 }
 
+/* returns whether the device needs a reprobe */
+static bool __hid_bpf_unlink(struct hid_bpf_ops *ops, struct hid_device *hdev)
+{
+	struct hid_bpf_ops *e;
+	bool reconnect = false;
+
+	mutex_lock(&hdev->bpf.prog_list_lock);
+
+	list_del_rcu(&ops->list);
+	synchronize_srcu(&hdev->bpf.srcu);
+	ops->hdev = NULL;
+
+	if (hdev->bpf.rdesc_ops == ops) {
+		hdev->bpf.rdesc_ops = NULL;
+		/* no need to reprobe a device which is going away */
+		reconnect = !hdev->bpf.destroyed;
+	}
+
+	if (ops->hid_device_event) {
+		list_for_each_entry(e, &hdev->bpf.prog_list, list) {
+			if (e->hid_device_event)
+				goto out_unlock;
+		}
+		hid_bpf_free_event_data(hdev);
+	}
+
+out_unlock:
+	mutex_unlock(&hdev->bpf.prog_list_lock);
+
+	return reconnect;
+}
+
 static int hid_bpf_reg(void *kdata, struct bpf_link *link)
 {
 	struct hid_bpf_ops *ops = kdata;
@@ -219,12 +251,6 @@ static int hid_bpf_reg(void *kdata, struct bpf_link *link)
 		hdev->bpf.rdesc_ops = ops;
 	}
 
-	if (ops->hid_device_event) {
-		err = hid_bpf_allocate_event_data(hdev);
-		if (err)
-			goto out_unlock;
-	}
-
 	ops->hdev = hdev;
 	if (ops->flags & BPF_F_BEFORE)
 		list_add_rcu(&ops->list, &hdev->bpf.prog_list);
@@ -235,6 +261,16 @@ static int hid_bpf_reg(void *kdata, struct bpf_link *link)
 out_unlock:
 	mutex_unlock(&hdev->bpf.prog_list_lock);
 
+	/* sleepable, outside prog_list_lock: hid_bpf_unreg() waits for srcu under it */
+	if (!err && ops->hid_device_event) {
+		err = hid_bpf_attach_event_data(hdev);
+		if (err) {
+			__hid_bpf_unlink(ops, hdev);
+			hid_put_device(hdev);
+			return err;
+		}
+	}
+
 	if (err) {
 		if (hdev->bpf.rdesc_ops == ops)
 			hdev->bpf.rdesc_ops = NULL;
@@ -250,26 +286,14 @@ static void hid_bpf_unreg(void *kdata, struct bpf_link *link)
 {
 	struct hid_bpf_ops *ops = kdata;
 	struct hid_device *hdev;
-	bool reconnect = false;
+	bool reconnect;
 
 	hdev = ops->hdev;
 
 	if (!hdev)
 		return;
 
-	mutex_lock(&hdev->bpf.prog_list_lock);
-
-	list_del_rcu(&ops->list);
-	synchronize_srcu(&hdev->bpf.srcu);
-	ops->hdev = NULL;
-
-	if (hdev->bpf.rdesc_ops == ops) {
-		hdev->bpf.rdesc_ops = NULL;
-		/* no need to reprobe a device which is going away */
-		reconnect = !hdev->bpf.destroyed;
-	}
-
-	mutex_unlock(&hdev->bpf.prog_list_lock);
+	reconnect = __hid_bpf_unlink(ops, hdev);
 
 	if (reconnect)
 		hid_bpf_reconnect(hdev);
diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index cab1c7d6b096..f29bc6891cd3 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2127,7 +2127,7 @@ static int __hid_input_report(struct hid_device *hid, enum hid_report_type type,
 	struct hid_report_enum *report_enum;
 	struct hid_driver *hdrv;
 	struct hid_report *report;
-	int ret = 0;
+	int ret = 0, idx;
 
 	if (!hid)
 		return -ENODEV;
@@ -2140,6 +2140,8 @@ static int __hid_input_report(struct hid_device *hid, enum hid_report_type type,
 		return -EBUSY;
 	}
 
+	idx = hid_bpf_event_begin(hid);
+
 	if (!hid->driver) {
 		ret = -ENODEV;
 		goto unlock;
@@ -2180,6 +2182,7 @@ static int __hid_input_report(struct hid_device *hid, enum hid_report_type type,
 	ret = hid_report_raw_event(hid, type, data, bufsize, size, interrupt);
 
 unlock:
+	hid_bpf_event_end(hid, idx);
 	if (!lock_already_taken)
 		up(&hid->driver_input_lock);
 	return ret;
diff --git a/include/linux/hid_bpf.h b/include/linux/hid_bpf.h
index 3a47420a0868..fde49ed60527 100644
--- a/include/linux/hid_bpf.h
+++ b/include/linux/hid_bpf.h
@@ -183,13 +183,13 @@ struct hid_bpf_ops {
 	struct hid_device *hdev;
 };
 
+struct hid_bpf_event_data;
+
 /* stored in each device */
 struct hid_bpf {
-	u8 *device_data;		/* allocated when a bpf program of type
-					 * SEC(f.../hid_bpf_device_event) has been attached
-					 * to this HID device
-					 */
-	u32 allocated_data;
+	struct hid_bpf_event_data __rcu *event_data;	/* buffer of the hid_device_event
+							 * programs, while started
+							 */
 	bool destroyed;			/* prevents the assignment of any progs */
 	bool started;			/* between hid_hw_start() and hid_hw_stop(),
 					 * checked by the kfuncs under srcu
@@ -212,6 +212,8 @@ int dispatch_hid_bpf_raw_requests(struct hid_device *hdev,
 				  u64 source, bool from_bpf);
 int dispatch_hid_bpf_output_report(struct hid_device *hdev, __u8 *buf, u32 size,
 				   u64 source, bool from_bpf);
+int hid_bpf_event_begin(struct hid_device *hdev);
+void hid_bpf_event_end(struct hid_device *hdev, int idx);
 int hid_bpf_start_device(struct hid_device *hdev);
 void hid_bpf_stop_device(struct hid_device *hdev);
 void hid_bpf_destroy_device(struct hid_device *hid);
@@ -232,6 +234,8 @@ static inline int dispatch_hid_bpf_raw_requests(struct hid_device *hdev,
 						u64 source, bool from_bpf) { return 0; }
 static inline int dispatch_hid_bpf_output_report(struct hid_device *hdev, __u8 *buf, u32 size,
 						 u64 source, bool from_bpf) { return 0; }
+static inline int hid_bpf_event_begin(struct hid_device *hdev) { return 0; }
+static inline void hid_bpf_event_end(struct hid_device *hdev, int idx) {}
 static inline int hid_bpf_start_device(struct hid_device *hdev) { return 0; }
 static inline void hid_bpf_stop_device(struct hid_device *hdev) {}
 static inline void hid_bpf_destroy_device(struct hid_device *hid) {}

-- 
2.56.1

