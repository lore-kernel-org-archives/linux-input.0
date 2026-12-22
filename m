Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968210;
	b=XvTHNk5Z+N/um+wSo8i06N52LqHe1n4ztHcd5n/MgcTgBuXLs6wwOH0WKWKqGnni7v4e
	 W4FSGKmmMUsy0CvoofEOPUUKFeB0AKvrDkpXiFYmIFcffmMpBemZaNFvOddAEOxO83cQ6
	 Bze/kox+bkZ2CWD2nbY6Qvghqy4CKNsc813EwNU5HrAYYAsuJxjwoy+Mi+t4MkU3hAJsJ
	 fpXWDH+g/WPrh1eZkgYL9swMGPP/FpR8FsOUXwmkEk0Imtfw0ef468BiciWHTk6z/Duan
	 647pn3WWrZ6QUQ7VpoSbVHu3dV0Zf9cJb1sWhVLK0dt/m9GpO5v+WfL18gWfCblNoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968210;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eTLXEgLg2vqFzgd0kjZer86VH0BX2D20lFQwhKCkKqo=;
	b=J3Aiy1iVFvNe/JKIlldz+u1Y4dYL2iv7zWp/J0lg1eWKeVrEv6fFvWLVRmIFEroamE4C
	 eJGSnr3Ohg+Jeoq/oexW9pB7G5n73u33LC/oEee8kx2KWaMBCAFUsUO4OMRXlQXFU55ML
	 jn+qO0cOXwQ4fNAZMMHoHdQatnV20o/NVdOXBhmXTbImYboOgbkUwpf/ehW8XLQf3H13s
	 G80MPj55850Cxnq/dsu2DrqO3nC6NhDEkQpQBZrsdtLaPlQyHHVLpSHBdW52upUj3Otki
	 qQR5DY5LCAGaz6bTv0TZKHrplk48mET1HmjKctei5Uvcdn8RoQQT8YpAplfKbxOaf9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xf9+6cY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E726B606A680;
	Tue, 22 Dec 2026 19:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xf9+6cY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12241F000DE;
	Tue, 22 Dec 2026 19:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968209;
	bh=eTLXEgLg2vqFzgd0kjZer86VH0BX2D20lFQwhKCkKqo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xf9+6cY6Jiqm7//eaO7k1+ItP/wNDy94mxNkt6FFMCq4JJIGR7wN4EVGA2LOn19xu
	 l+yvbyDxs81lqwVMautRxAGyrzzbVEHfXDc7NZXXPR6NW3MpVpW0+Pnl0+75A+c6mK
	 KTudMgluSF8zZRyXZ/5uBWGpJ9w+Ba+E6YyM+iIlG68Y4VFpECAJJIQ/b1Z0Swai8a
	 eZ3UlLGF2EvjDUiLIf5LK0KdCs4yQkJMfOxlmIEfjMt/Lk11jQsk4AQL6o4mtsxl/I
	 YfweYiNcPfIOvj88yij/XLTgxlLzDmg6ZJ3lHC/Q9PCZP7m9NTBu9t+jwzFvSc024v
	 by1VaZd2oWkzQ==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:59 +0100
Subject: [PATCH 08/20] HID: bpf: keep the kfuncs away from a stopped device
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-8-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>, 
 Sechang Lim <rhkrqnwk98@gmail.com>, Xiang Mei <xmei5@asu.edu>, 
 Yassine Ouamer <yassine.ouamer@proton.me>, linux-kernel@vger.kernel.org, 
 linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
 Alexei Starovoitov <ast@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=6174;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=uZDUnelvN8C2fybKcjA5emJ2xsDUqN46otJdE7xrtkY=;
 b=qbz36NRAL3AS2v36ISFC7BPi+zCVaiWxC+ukQZKtIpSjJDLZ+8oIj6eB7BTP6jar5ZYqCQ/Zx
 Azj0Iv8ARyMBhZSA2kdPq6S3xYbA0NwZQpF52otAyzz2/pC8nj8m/aH
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Unbinding the driver stops the transport in hid_hw_stop(), then frees
the reports in hid_close_report(). The HID-BPF kfuncs don't follow
that: hid_bpf_hw_request() and hid_bpf_hw_output_report() look up the
report and then use the transport, and hid_bpf_try_input_report() looks
up the report without driver_input_lock when not called from a device
event. Any of them racing the unbind uses freed reports, or a stopped
transport.

hidraw doesn't have that problem as hid_disconnect() cuts its users off
in hid_hw_stop(), before the transport stops. Do the same for HID-BPF:
hdev->bpf.started is set once hid_hw_start() succeeds, and
hid_hw_stop() clears it and waits for the hdev->bpf.srcu readers before
anything else. The kfuncs check it inside the read side, along with
hdev->bpf.destroyed.

hid_bpf_input_report() takes driver_input_lock before the SRCU read
side, and the unbind waits for the readers with driver_input_lock held:
no reader waits for that lock.

Fixes: ebc0d8093e8c ("HID: bpf: implement HID-BPF through bpf_struct_ops")
Reported-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Closes: https://lore.kernel.org/r/DML8NIYTERIZ.1GLZ1R1VJPLUG@gmail.com
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 36 +++++++++++++++++++++++++++++++++---
 drivers/hid/hid-core.c             |  3 +++
 include/linux/hid_bpf.h            |  7 +++++++
 3 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 3f1c574c1fcd..32f93b037410 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -295,6 +295,15 @@ int hid_bpf_reconnect(struct hid_device *hdev)
 	return 0;
 }
 
+/*
+ * Under hdev->bpf.srcu: the reports are parsed and the transport is
+ * started, until hid_hw_stop() or hid_bpf_destroy_device() waits for us.
+ */
+static bool hid_bpf_device_usable(struct hid_device *hdev)
+{
+	return !READ_ONCE(hdev->bpf.destroyed) && READ_ONCE(hdev->bpf.started);
+}
+
 /* Disables missing prototype warnings */
 __bpf_kfunc_start_defs();
 
@@ -437,9 +446,8 @@ hid_bpf_hw_request(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz,
 	if (ctx_kern->from_bpf)
 		return -EDEADLOCK;
 
-	/* hid_bpf_destroy_device() waits for us before the transport goes away */
 	guard(srcu)(&ctx->hid->bpf.srcu);
-	if (ctx->hid->bpf.destroyed)
+	if (!hid_bpf_device_usable(ctx->hid))
 		return -ENODEV;
 
 	/* check arguments */
@@ -503,7 +511,7 @@ hid_bpf_hw_output_report(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz)
 		return -EDEADLOCK;
 
 	guard(srcu)(&ctx->hid->bpf.srcu);
-	if (ctx->hid->bpf.destroyed)
+	if (!hid_bpf_device_usable(ctx->hid))
 		return -ENODEV;
 
 	/* check arguments */
@@ -532,6 +540,11 @@ __hid_bpf_input_report(struct hid_bpf_ctx *ctx, enum hid_report_type type, u8 *b
 	if (ctx_kern->from_bpf)
 		return -EDEADLOCK;
 
+	/* hid_bpf_try_input_report() may not hold driver_input_lock */
+	guard(srcu)(&ctx->hid->bpf.srcu);
+	if (!hid_bpf_device_usable(ctx->hid))
+		return -ENODEV;
+
 	/* check arguments */
 	ret = __hid_bpf_hw_check_params(ctx, buf, &size, type, false);
 	if (ret)
@@ -653,6 +666,23 @@ int hid_bpf_connect_device(struct hid_device *hdev)
 }
 EXPORT_SYMBOL_GPL(hid_bpf_connect_device);
 
+void hid_bpf_start_device(struct hid_device *hdev)
+{
+	WRITE_ONCE(hdev->bpf.started, true);
+}
+EXPORT_SYMBOL_GPL(hid_bpf_start_device);
+
+/* the kfuncs stop using the reports and the transport */
+void hid_bpf_stop_device(struct hid_device *hdev)
+{
+	if (!hdev->bpf.started)
+		return;
+
+	WRITE_ONCE(hdev->bpf.started, false);
+	synchronize_srcu(&hdev->bpf.srcu);
+}
+EXPORT_SYMBOL_GPL(hid_bpf_stop_device);
+
 void hid_bpf_disconnect_device(struct hid_device *hdev)
 {
 	kfree(hdev->bpf.device_data);
diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 85252fa1699f..6caf0dcbc7d1 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2442,6 +2442,8 @@ int hid_hw_start(struct hid_device *hdev, unsigned int connect_mask)
 		}
 	}
 
+	hid_bpf_start_device(hdev);
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(hid_hw_start);
@@ -2460,6 +2462,7 @@ EXPORT_SYMBOL_GPL(hid_hw_start);
  */
 void hid_hw_stop(struct hid_device *hdev)
 {
+	hid_bpf_stop_device(hdev);
 	if (hdev->io_started)
 		hid_device_io_stop(hdev);
 	hid_disconnect(hdev);
diff --git a/include/linux/hid_bpf.h b/include/linux/hid_bpf.h
index 0db7f67319e7..598f675f34e4 100644
--- a/include/linux/hid_bpf.h
+++ b/include/linux/hid_bpf.h
@@ -191,6 +191,9 @@ struct hid_bpf {
 					 */
 	u32 allocated_data;
 	bool destroyed;			/* prevents the assignment of any progs */
+	bool started;			/* between hid_hw_start() and hid_hw_stop(),
+					 * checked by the kfuncs under srcu
+					 */
 
 	struct hid_bpf_ops *rdesc_ops;
 	struct list_head prog_list;
@@ -211,6 +214,8 @@ int dispatch_hid_bpf_output_report(struct hid_device *hdev, __u8 *buf, u32 size,
 				   u64 source, bool from_bpf);
 int hid_bpf_connect_device(struct hid_device *hdev);
 void hid_bpf_disconnect_device(struct hid_device *hdev);
+void hid_bpf_start_device(struct hid_device *hdev);
+void hid_bpf_stop_device(struct hid_device *hdev);
 void hid_bpf_destroy_device(struct hid_device *hid);
 int hid_bpf_device_init(struct hid_device *hid);
 void hid_bpf_device_free(struct hid_device *hid);
@@ -231,6 +236,8 @@ static inline int dispatch_hid_bpf_output_report(struct hid_device *hdev, __u8 *
 						 u64 source, bool from_bpf) { return 0; }
 static inline int hid_bpf_connect_device(struct hid_device *hdev) { return 0; }
 static inline void hid_bpf_disconnect_device(struct hid_device *hdev) {}
+static inline void hid_bpf_start_device(struct hid_device *hdev) {}
+static inline void hid_bpf_stop_device(struct hid_device *hdev) {}
 static inline void hid_bpf_destroy_device(struct hid_device *hid) {}
 static inline int hid_bpf_device_init(struct hid_device *hid) { return 0; }
 static inline void hid_bpf_device_free(struct hid_device *hid) {}

-- 
2.56.1

