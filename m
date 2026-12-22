Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968204;
	b=3/Z+n3NrURcYuZxx9ExiOj8M0nedgTfVrGHeLJoyWSE3ze+r5KnXFXIYgRKwj3O2Cz87
	 XXoW8TBwDeBed1Nr97D32pWwoDp3fL5ho5zIdXtP5Kjb5xISHCWKo+d74vEPONvhKXpNa
	 BuOgDPwxzlnPTmE8zTay/wikKqf5h8NvoZh6YB7phy351LqSlIg2t7Qery6eIYSbqtLA+
	 8y+UlQQpl5N+/1cKzY8GgRWFW9BqwvOT48hjBM3cfk074FBoG5cTPw1tAS/9D0avkypQP
	 AI90+ntuBRL2NaNEm3xQmbj3q3fyy4UVq9VAeqQXbjTmNjkig0HXUcgXvxsv4cul7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968204;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9/aMtA0j1Tlcvx8c4LEE91U2SnIVZ1lkBHv/YX/nM/M=;
	b=Lr2fPL528nqTl5jyPjLkAfX0ptzMlahBDP6CVVyb3BqYPaxCqSw6wV1lxTbY/YlqZnhO
	 dEBX0ydEC7bV3QaVBG+3Fwl46s8UIdsWvYmKuRxRvJZk14KJXVUsTrQj5I5nK10txDBSv
	 JQplNHgIe1uJAI+iuug5nSYHE4Fl/GAIuj+M/epudz3y3zjpJ6ZiWUmWSHQ0w6GIlaAbP
	 QsF3fipqOtXdU13+gaSO8mA/QtwEwWSBFK91yJ35WeGVFaxbDjfahjs8cpUrS1JUOYnDy
	 JTisD6XZsaK1yup3ZQbtVLnBUV0UgzQu3b+21kkfd43X2mEaNrKj6C9y2292Lf+V88g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KO12v8Sz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16A3606A334;
	Tue, 22 Dec 2026 19:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KO12v8Sz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347491F000DC;
	Tue, 22 Dec 2026 19:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968203;
	bh=9/aMtA0j1Tlcvx8c4LEE91U2SnIVZ1lkBHv/YX/nM/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KO12v8SzJJ+STbFHgLdH3trGL7tXMH0ruXhsafesSrJLbxpxUpVtFTiTQYMDVzBFh
	 BNqAE6jYBrPa8ttr9v05shC+W2c1fAYc/Ih26ch09UTj+HUqfyBa83uSYF/u+gSPtf
	 G3FIvHh1too3e8hrd2dfIL1c8A/5xRZZX5K6TqP4oVfV5fYN+b7SlGNJEEzxigZafs
	 suG5sRGfmlsb4NW6eUYg4/zogyrMcCqlpbRwx//k0+RHho77VPo5Zbvnw/5hscA9iT
	 Icc4gju7R1Ai1jNzA6AERwYCIjOp4f3H/n7xoXCPy+fqQpo7Py7Tm/ovUiWkghAxRV
	 QarSKyNaBUZ6Q==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:57 +0100
Subject: [PATCH 06/20] HID: bpf: keep hdev->bpf.srcu until the device is
 freed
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-6-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=7856;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=4YccCs4spi/xV9bXT+UH7Zcu0Y1q28M3B9yaP1ozqtY=;
 b=CF8D9V5fIh8GggjwBYvnaj1NbA4lA1rFHSk+oLNOmasAM+gxaDR3GNdXsNXy0ECqtqnMs7OI6
 zbEPoH0bb22BL+KHZXSSI84cmGvY1+cuVXuCTJt16etcr6qC2ZFJyW6
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

hid_bpf_destroy_device() cleans up hdev->bpf.srcu, but the hid_device
outlives it: a struct_ops registration may have found the device just
before, and a sleepable program may hold a HID-BPF context on it. The
"destroyed" flag checked before taking the SRCU read lock only narrows
the window: a dispatcher can still lock a cleaned up SRCU.

Holding a reference on the device must be enough to use its SRCU.

Fixes: 6cd735f0e57a ("HID: bpf: protect HID-BPF prog_list access by a SRCU")
Reported-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Closes: https://lore.kernel.org/r/179317460937.87455.1799017093083467190@stu.pku.edu.cn
Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Link: https://lore.kernel.org/r/DML8NIYTERIZ.1GLZ1R1VJPLUG@gmail.com
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c   | 37 ++++++++++++++++++++++++++----------
 drivers/hid/bpf/hid_bpf_struct_ops.c | 16 ++++++++++++++--
 drivers/hid/hid-core.c               | 20 ++++++++-----------
 include/linux/hid_bpf.h              |  2 ++
 4 files changed, 51 insertions(+), 24 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index c92f768b6298..001cdc807600 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -109,13 +109,15 @@ int dispatch_hid_bpf_raw_requests(struct hid_device *hdev,
 	struct hid_bpf_ops *e;
 	int ret, idx;
 
-	if (unlikely(hdev->bpf.destroyed))
-		return -ENODEV;
-
 	if (rtype >= HID_REPORT_TYPES)
 		return -EINVAL;
 
 	idx = srcu_read_lock(&hdev->bpf.srcu);
+	if (unlikely(hdev->bpf.destroyed)) {
+		ret = -ENODEV;
+		goto out;
+	}
+
 	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
 				 srcu_read_lock_held(&hdev->bpf.srcu)) {
 		if (!e->hid_hw_request)
@@ -149,10 +151,12 @@ int dispatch_hid_bpf_output_report(struct hid_device *hdev,
 	struct hid_bpf_ops *e;
 	int ret, idx;
 
-	if (unlikely(hdev->bpf.destroyed))
-		return -ENODEV;
-
 	idx = srcu_read_lock(&hdev->bpf.srcu);
+	if (unlikely(hdev->bpf.destroyed)) {
+		ret = -ENODEV;
+		goto out;
+	}
+
 	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
 				 srcu_read_lock_held(&hdev->bpf.srcu)) {
 		if (!e->hid_hw_output_report)
@@ -434,6 +438,11 @@ hid_bpf_hw_request(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz,
 	if (ctx_kern->from_bpf)
 		return -EDEADLOCK;
 
+	/* hid_bpf_destroy_device() waits for us before the transport goes away */
+	guard(srcu)(&ctx->hid->bpf.srcu);
+	if (ctx->hid->bpf.destroyed)
+		return -ENODEV;
+
 	/* check arguments */
 	ret = __hid_bpf_hw_check_params(ctx, buf, &size, rtype, true);
 	if (ret)
@@ -494,6 +503,10 @@ hid_bpf_hw_output_report(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz)
 	if (ctx_kern->from_bpf)
 		return -EDEADLOCK;
 
+	guard(srcu)(&ctx->hid->bpf.srcu);
+	if (ctx->hid->bpf.destroyed)
+		return -ENODEV;
+
 	/* check arguments */
 	ret = __hid_bpf_hw_check_params(ctx, buf, &size, HID_OUTPUT_REPORT, true);
 	if (ret)
@@ -647,18 +660,15 @@ void hid_bpf_disconnect_device(struct hid_device *hdev)
 }
 EXPORT_SYMBOL_GPL(hid_bpf_disconnect_device);
 
+/* can be called more than once, hdev->bpf.srcu stays usable until hiddev_free() */
 void hid_bpf_destroy_device(struct hid_device *hdev)
 {
 	if (!hdev)
 		return;
 
-	/* mark the device as destroyed in bpf so we don't reattach it */
-	hdev->bpf.destroyed = true;
-
 	__hid_bpf_ops_destroy_device(hdev);
 
 	synchronize_srcu(&hdev->bpf.srcu);
-	cleanup_srcu_struct(&hdev->bpf.srcu);
 }
 EXPORT_SYMBOL_GPL(hid_bpf_destroy_device);
 
@@ -672,6 +682,13 @@ int hid_bpf_device_init(struct hid_device *hdev)
 }
 EXPORT_SYMBOL_GPL(hid_bpf_device_init);
 
+/* A reference to hdev is enough to use hdev->bpf.srcu */
+void hid_bpf_device_free(struct hid_device *hdev)
+{
+	cleanup_srcu_struct(&hdev->bpf.srcu);
+}
+EXPORT_SYMBOL_GPL(hid_bpf_device_free);
+
 static int __init hid_bpf_init(void)
 {
 	int err;
diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
index cdfbe8027bcb..e055313ffb7c 100644
--- a/drivers/hid/bpf/hid_bpf_struct_ops.c
+++ b/drivers/hid/bpf/hid_bpf_struct_ops.c
@@ -197,10 +197,13 @@ static int hid_bpf_reg(void *kdata, struct bpf_link *link)
 	if (IS_ERR(hdev))
 		return PTR_ERR(hdev);
 
-	ops->hdev = hdev;
-
 	mutex_lock(&hdev->bpf.prog_list_lock);
 
+	if (hdev->bpf.destroyed) {
+		err = -ENODEV;
+		goto out_unlock;
+	}
+
 	count = list_count_nodes(&hdev->bpf.prog_list);
 	if (count >= HID_BPF_MAX_PROGS_PER_DEV) {
 		err = -E2BIG;
@@ -222,6 +225,7 @@ static int hid_bpf_reg(void *kdata, struct bpf_link *link)
 			goto out_unlock;
 	}
 
+	ops->hdev = hdev;
 	if (ops->flags & BPF_F_BEFORE)
 		list_add_rcu(&ops->list, &hdev->bpf.prog_list);
 	else
@@ -324,6 +328,14 @@ void __hid_bpf_ops_destroy_device(struct hid_device *hdev)
 	int count = 0;
 
 	mutex_lock(&hdev->bpf.prog_list_lock);
+	/* the references below are only dropped once */
+	if (hdev->bpf.destroyed) {
+		mutex_unlock(&hdev->bpf.prog_list_lock);
+		return;
+	}
+
+	/* mark the device as destroyed in bpf so we don't reattach it */
+	hdev->bpf.destroyed = true;
 	list_for_each_entry(e, &hdev->bpf.prog_list, list) {
 		e->hdev = NULL;
 		count++;
diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 32b3c11a7ce6..85252fa1699f 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -769,6 +769,7 @@ void hiddev_free(struct kref *ref)
 
 	hid_close_report(hid);
 	hid_free_bpf_rdesc(hid);
+	hid_bpf_device_free(hid);
 	kfree(hid->dev_rdesc);
 	kfree(hid);
 }
@@ -3091,6 +3092,13 @@ struct hid_device *hid_allocate_device(void)
 	if (hdev == NULL)
 		return ERR_PTR(ret);
 
+	/* hiddev_free() needs it, so do it before device_initialize() */
+	ret = hid_bpf_device_init(hdev);
+	if (ret) {
+		kfree(hdev);
+		return ERR_PTR(ret);
+	}
+
 	device_initialize(&hdev->dev);
 	hdev->dev.release = hid_device_release;
 	hdev->dev.bus = &hid_bus_type;
@@ -3109,19 +3117,7 @@ struct hid_device *hid_allocate_device(void)
 	INIT_LIST_HEAD(&hdev->batteries);
 #endif
 
-	ret = hid_bpf_device_init(hdev);
-	if (ret)
-		goto out_err;
-
 	return hdev;
-
-out_err:
-	/* init_srcu_struct() was called but failed; the SRCU struct
-	 * is not usable.  Skip hid_destroy_device() which would call
-	 * cleanup_srcu_struct() on the failed state.
-	 */
-	put_device(&hdev->dev);
-	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL_GPL(hid_allocate_device);
 
diff --git a/include/linux/hid_bpf.h b/include/linux/hid_bpf.h
index 19fffa4574a4..0db7f67319e7 100644
--- a/include/linux/hid_bpf.h
+++ b/include/linux/hid_bpf.h
@@ -213,6 +213,7 @@ int hid_bpf_connect_device(struct hid_device *hdev);
 void hid_bpf_disconnect_device(struct hid_device *hdev);
 void hid_bpf_destroy_device(struct hid_device *hid);
 int hid_bpf_device_init(struct hid_device *hid);
+void hid_bpf_device_free(struct hid_device *hid);
 const u8 *call_hid_bpf_rdesc_fixup(struct hid_device *hdev, const u8 *rdesc, unsigned int *size);
 #else /* CONFIG_HID_BPF */
 static inline u8 *dispatch_hid_bpf_device_event(struct hid_device *hid, enum hid_report_type type,
@@ -232,6 +233,7 @@ static inline int hid_bpf_connect_device(struct hid_device *hdev) { return 0; }
 static inline void hid_bpf_disconnect_device(struct hid_device *hdev) {}
 static inline void hid_bpf_destroy_device(struct hid_device *hid) {}
 static inline int hid_bpf_device_init(struct hid_device *hid) { return 0; }
+static inline void hid_bpf_device_free(struct hid_device *hid) {}
 static inline const u8 *call_hid_bpf_rdesc_fixup(struct hid_device *hdev, const u8 *rdesc,
 						 unsigned int *size) { return rdesc; }
 

-- 
2.56.1

