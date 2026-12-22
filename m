Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968220;
	b=LW+tn5W/XXRgGrSME61D3wYQU6FcP+9wESSznsT6X4ZajjhBFbg5WwWWGYo+GxZhTpuI
	 XA6H+dx/ylLWngYA+JClglXcTZ8weqclYzU40v9p+lHTj1ZpdJRIj00PLPGo3sp49rTr4
	 569PNJpB+YQv89dLbeqEypxPFyxAMW0QJLpHRkGASwMMQQtynqP/CWBcWskWuek1TGWvC
	 nLZZfQgCKh9cXE2de716JSkG+3SrcsW2TECFpYNrSWz/cFDKfxfhnsaWPPHZc64+brxeO
	 wv7gUUAJhVjHwX4mt0R/leOx/nnora5hkIN3HpXHQhjJZDfOctLOD4+eWExeDW+kBIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968220;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/A4ngb/iQtq+6Oef3mXOt9VCV1CGFb0vHK7J1nj8axc=;
	b=X9GqmTXWibg3EsaiGhn3RZch1NtxG7d8nxGWNSvvuEU5eIVOb/+NIAQyGXhVfv0JJF3G
	 BgqAPRV+OXCU91vHpWa/VmpBWO3DBlQ3uojn3C8dfjZ3gWdgfCkKuwNnf4LPtYuQBzMw4
	 j77Mf939DdvYblYkChSc0s+vCMZq50mOKYzsD9VuUM8+ait+J7miqg5gh2Lsh2YdjhxLu
	 SJrvBibHrvCLC5mG20LJzYVmBny+okIOdjS/iESYP7lYXecF8L0vspjphtG/b93FGa/S7
	 RvjSMz0fEdzl3X8NtbZClFEwMHTJQqrrbKHlnfKngwvLRjUeRqfDhXJifWXK75/h9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oySs2GTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFF7606A6A0;
	Tue, 22 Dec 2026 19:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oySs2GTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B4C81F000E7;
	Tue, 22 Dec 2026 19:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968220;
	bh=/A4ngb/iQtq+6Oef3mXOt9VCV1CGFb0vHK7J1nj8axc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oySs2GTqo/CAtdZx8mdcsVlKhq8j3/SqYuJli7WJ+ZKL+yBW6pJlf+KSESZbfoBvY
	 +gcHLrNN7d2BF0DIhEjylsmPfHXeeU4VQPZfi63pWCk0HVxCfS6BGOTtn/UgNxfzgL
	 vOLp62aa8fNELnT+oaFPlh/qHlS1HfqM/yeDFerZvivwjMw321XshhXx5fZzYlsFl5
	 nOSMSy8PwzeEO5wL7/YIX+ue/cEAgBSAjZaGSfagzlldobpGaZFqz4JLVmuo6Ux0jy
	 2GCkdZfAUquEPgJIPB2hnfZUPO2ciEPe63YQ5Mides1s5+7AUlSJME/et1+B/BijCM
	 hu//MXoe0/e4A==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:03 +0100
Subject: [PATCH 12/20] HID: bpf: keep the registration reference until
 hid_bpf_unreg()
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-12-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=2754;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=AGafNmpc5P615DoFa1JlxjIThlsE7/DKyuiGfmoI23g=;
 b=nh0qJYlM8rTIT/FIVL++B7jivS0XUZIZ4olPn7+o38ee6YWitUfs6btu8WTQ6AHXKML7UQZ0U
 yVpVErjiinIC1R9bfuTGADqTduweaUzr1JdkyvXWfBgrM4Tae1ifbUy
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

hid_bpf_reg() takes a reference on the device for the registration, but
__hid_bpf_ops_destroy_device() drops it, and clears ops->hdev to tell
hid_bpf_unreg() it doesn't have to. Both sides are racing on that
reference.

Let the registration keep its reference until hid_bpf_unreg(), like any
other user of the device: hid_destroy_device() only marks the device
destroyed, which keeps the programs from running and from being
attached, and hid_bpf_unreg() always unlinks its program and drops the
reference. A destroyed device stays allocated, off the bus, until its
programs are detached, as it does for an open hidraw node. It isn't
reprobed when its report descriptor fixup goes away.

Fixes: ebc0d8093e8c ("HID: bpf: implement HID-BPF through bpf_struct_ops")
Reported-by: Sechang Lim <rhkrqnwk98@gmail.com>
Closes: https://lore.kernel.org/r/20261125164728.24914-1-rhkrqnwk98@gmail.com
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_struct_ops.c | 28 ++++------------------------
 1 file changed, 4 insertions(+), 24 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
index e055313ffb7c..00a7c48f1380 100644
--- a/drivers/hid/bpf/hid_bpf_struct_ops.c
+++ b/drivers/hid/bpf/hid_bpf_struct_ops.c
@@ -254,24 +254,20 @@ static void hid_bpf_unreg(void *kdata, struct bpf_link *link)
 
 	hdev = ops->hdev;
 
-	/* check if __hid_bpf_ops_destroy_device() has been called */
 	if (!hdev)
 		return;
 
 	mutex_lock(&hdev->bpf.prog_list_lock);
 
-	if (!ops->hdev) {
-		mutex_unlock(&hdev->bpf.prog_list_lock);
-		return;
-	}
-
 	list_del_rcu(&ops->list);
 	synchronize_srcu(&hdev->bpf.srcu);
 	ops->hdev = NULL;
 
-	reconnect = hdev->bpf.rdesc_ops == ops;
-	if (reconnect)
+	if (hdev->bpf.rdesc_ops == ops) {
 		hdev->bpf.rdesc_ops = NULL;
+		/* no need to reprobe a device which is going away */
+		reconnect = !hdev->bpf.destroyed;
+	}
 
 	mutex_unlock(&hdev->bpf.prog_list_lock);
 
@@ -324,26 +320,10 @@ static struct bpf_struct_ops bpf_hid_bpf_ops = {
 
 void __hid_bpf_ops_destroy_device(struct hid_device *hdev)
 {
-	struct hid_bpf_ops *e;
-	int count = 0;
-
 	mutex_lock(&hdev->bpf.prog_list_lock);
-	/* the references below are only dropped once */
-	if (hdev->bpf.destroyed) {
-		mutex_unlock(&hdev->bpf.prog_list_lock);
-		return;
-	}
-
 	/* mark the device as destroyed in bpf so we don't reattach it */
 	hdev->bpf.destroyed = true;
-	list_for_each_entry(e, &hdev->bpf.prog_list, list) {
-		e->hdev = NULL;
-		count++;
-	}
 	mutex_unlock(&hdev->bpf.prog_list_lock);
-
-	while (count--)
-		hid_put_device(hdev);
 }
 
 static int __init hid_bpf_struct_ops_init(void)

-- 
2.56.1

