Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968206;
	b=okNw2omr9SAgUrAUHoYgYmngWHm84LmqMBo6OXZZOwygAkHmH4ggNZG9A4LSpMq2kiOo
	 dbEev32XfiNS+RY+ocofvvPQdTbJPZuWwc1gTPcP+WeQlSnLteVP9fhO7itsXZNkFx4vh
	 ZLjNi2IfXmZGWi33em0Abkyd4Tc28TlvyPfihgVg+HZu3FQV6EzLICRL06MajJi2o1bxL
	 WPjbBZVhw2exyzD2kHg6pwUaf3+/u1YqZhnelkmudF3FAAN3h8/mzNBgKGJ7/DjoZlS+M
	 pH3+pGPM1NraLZ0rxkqMmPypY72CzfKreEa/EVNIxItEhItZUot7BfOJpdR2HrIZCkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968206;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r13FXJrGJA8PuXH4YrazZFyMbLOnYE6ErKgZubn2VSE=;
	b=YOamv3NUNZtdntvPZzFLJCr8dI6H8LpyJvwjVK1Eh5Q6Fe6bPt/4X8x0gL5fMEzJFkMF
	 LEEwQyDcLLUXk92nVs4pQDYfn0ZBLSuyX1E8Z3zjJDeI+sp6k0dlc3W0vjp63MPvefcd6
	 NPY7Savf/AyefPZHNvXNVJ4IVkObXRy6u1xq+BuynAuSy/YKM2P6DoCUbE0WbiFRU69sx
	 M3zPpZstnh7DU+qGcct4hgfSRsQZFhABpsfvyyrAG2S7v+QZ42P4fHN6FsMbD5SBG+AGH
	 F3kVRgS7rq8tcJdAfh4P8lt9WNFiV2el0t76+t2KVzbjQeuh9kmmQ2JUGh1gJ08WguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjoUKwCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A493B606A697;
	Tue, 22 Dec 2026 19:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjoUKwCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7C51F000D9;
	Tue, 22 Dec 2026 19:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968206;
	bh=r13FXJrGJA8PuXH4YrazZFyMbLOnYE6ErKgZubn2VSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TjoUKwCHFuOqXttBXBenX8gyJwVQhZpeGdB/2dmE+oa91/j6v/px6zKiausW8i7bB
	 ghRL5BG190VNxt0PE6w0RFBujx0ImWspS+9MN+83eqeZjjPKgv3n10sm5mZxi5Am7s
	 CqV8I8wlmCiraBY+k6t9sqP+1yQRrEUi9WeOb2SLvSWNxMpBfzuxhL4JFhpp09Nk6k
	 wshVpm6WcmTFtIRWhpAh81pWhxVK7bHTnfRj5Aaqy2jwC+PeQK435LbL3Yn/rr31Lt
	 f+jiieDkdv0efhQMBiLEHInfxs7JFSkLb7XyzNaoglTazrk6NucNWF5nIysbk4an+y
	 9AnVl0vTTrSCg==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:58 +0100
Subject: [PATCH 07/20] HID: bpf: walk prog_list under hdev->bpf.srcu in
 device events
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-7-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=2992;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=NdHd1YcsTedRVEbl1dsDa7vIPqfyttezdtWtPcWL6RU=;
 b=hKo01fDzUqje1fd02dpTWOjHJnbOFFRqoyYSzHx521VT2zn5uHumGosYO/vwetc2W9f5wX37v
 EJO8GwIlL3FAPCy34Bu7MaIIGjlkG5WisRhd1wWPsmL0AVOz19p2AkG
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

hid_bpf_unreg() and hid_bpf_destroy_device() only wait for
hdev->bpf.srcu readers, but dispatch_hid_bpf_device_event() and
hid_bpf_connect_device() walk hdev->bpf.prog_list under plain RCU.
hid_bpf_unreg() can therefore return while a hid_device_event program
still runs, and a device event can check hdev->bpf.destroyed right
before the device is destroyed.

Use hdev->bpf.srcu there too, and check hdev->bpf.destroyed inside the
read side, like the other dispatchers. srcu_read_lock() is fine in the
interrupt context device events may come from, and nothing in the read
side waits on that SRCU or takes prog_list_lock.

Fixes: 6cd735f0e57a ("HID: bpf: protect HID-BPF prog_list access by a SRCU")
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 001cdc807600..3f1c574c1fcd 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -35,12 +35,14 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 	u32 allocated_data;
 	int ret;
 
-	if (unlikely(hdev->bpf.destroyed))
-		return ERR_PTR(-ENODEV);
-
 	if (type >= HID_REPORT_TYPES)
 		return ERR_PTR(-EINVAL);
 
+	/* hid_bpf_unreg() and hid_bpf_destroy_device() wait for us */
+	guard(srcu)(&hdev->bpf.srcu);
+	if (unlikely(hdev->bpf.destroyed))
+		return ERR_PTR(-ENODEV);
+
 	/*
 	 * No program has been attached yet. Pairs with smp_store_release()
 	 * in __hid_bpf_allocate_data().
@@ -63,20 +65,17 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 	memset(ctx_kern.data, 0, allocated_data);
 	memcpy(ctx_kern.data, data, *size);
 
-	rcu_read_lock();
-	list_for_each_entry_rcu(e, &hdev->bpf.prog_list, list) {
+	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
+				 srcu_read_lock_held(&hdev->bpf.srcu)) {
 		if (e->hid_device_event) {
 			ret = e->hid_device_event(&ctx_kern.ctx, type, source);
-			if (ret < 0) {
-				rcu_read_unlock();
+			if (ret < 0)
 				return ERR_PTR(ret);
-			}
 
 			if (ret)
 				ctx_kern.ctx.size = ret;
 		}
 	}
-	rcu_read_unlock();
 
 	ret = ctx_kern.ctx.size;
 	if (ret) {
@@ -634,15 +633,17 @@ int hid_bpf_connect_device(struct hid_device *hdev)
 {
 	bool need_to_allocate = false;
 	struct hid_bpf_ops *e;
+	int idx;
 
-	rcu_read_lock();
-	list_for_each_entry_rcu(e, &hdev->bpf.prog_list, list) {
+	idx = srcu_read_lock(&hdev->bpf.srcu);
+	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
+				 srcu_read_lock_held(&hdev->bpf.srcu)) {
 		if (e->hid_device_event) {
 			need_to_allocate = true;
 			break;
 		}
 	}
-	rcu_read_unlock();
+	srcu_read_unlock(&hdev->bpf.srcu, idx);
 
 	/* only allocate BPF data if there are programs attached */
 	if (!need_to_allocate)

-- 
2.56.1

