Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968235;
	b=5rD72QLlQ96q9XtuDnNqfgCwLZP62ix2EZLllzzeV1EueG006l2PgMDGvC9Sb6cm+mPP
	 6co3uC/9HoRVxWeANDoZZBJN/TrWVcW1VyIwYrxsUNE+UYJj9gntURvBxPUp0aH7cDT3w
	 FjZUR57gKkvHTn5okw712wLOdrk/K5lWInG7af1n7g6k8n8C01EYvrXuweuZszQmIT/Iu
	 jLxXqwWid2xVg0n0OxaZh8JAjK0TaHd81M/896BOdcyu4928lsXJBu0wt7AX4gW9M/OWb
	 TUiOzligoRmGUoTwiJwlbnTKbuQWMNNpKIIosIFIulAUu09Yo8RKnDUXqosAhPDC+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968235;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=38aaR7Zuvq+zb2HFzJtwz7TtYbKFA6T1YolwWCb20SY=;
	b=EuG75aYUAN109jH0/62ir9Vczz1uH3KMywO5b6G8/cC/fQl0OZCp7tiVhkDx6sGeqXYc
	 R4dpF//rCXwvHBqe2PqnjtDkHvAYb/tFAvpNjEFB/KDDdRLREdg+FtSlgy+bOBvxP/hoI
	 UpVd2sR5CgG/HLtGOSFwIdYktqVkGqFBD3rN5q4+W/zPjqWjTNHxpZ3b2nMwc5dqhC5Zj
	 PvugbAE0K0XLw4tFQ4+cJX5fB0RHgpzRoLpC+ZhavzNdrJ6hFN7T+N5cSQai7JRzPvS+O
	 yOgFhqvMTtrEJPTjFYi5GkzG6ha1PMesL5h189V77gcge+FyC0YPwN0KeRFLUhA73Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEkRNJGa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D414606A6A0;
	Tue, 22 Dec 2026 19:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEkRNJGa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7069A1F000DC;
	Tue, 22 Dec 2026 19:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968234;
	bh=38aaR7Zuvq+zb2HFzJtwz7TtYbKFA6T1YolwWCb20SY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dEkRNJGaoUbevGXBxw3Drr6QD67hi8SPV38kPCKF5jm5R8yWP8qhsU94+3mykd4GV
	 QfqGx/1pQAhbyBXpv/qJCQEA5kYkN4JGZFHIbGTE2sawM94LIT6Rd0SnhPUh3WFar8
	 KOx6fbiY6eiSlP5k+0RlaC12kt5c+nrreU1SBCSNb0Wwwep5PPWVsX+pOTVgeApq/a
	 eGcUHng8fp7r6feNUVUCCx539QqpGmwXQYUjVWgIXmzp2rpl3WcbOByvtPG3YEnIvM
	 dFIry4IaTEvjRBYP9bJ/+Je1+mEPxhWtkjQKO+cZ6qyc5rB9oMR+QAlFNj/T0kGhG8
	 kulMsKLF+AWrA==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:08 +0100
Subject: [PATCH 17/20] HID: bpf: allocate the device event buffer when the
 device starts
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-17-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=5375;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=5jEItaVkpxlDt4VDua8v3liUPOz+uinjsB0aHDwc34w=;
 b=0ZxXsgg4f/nB05rVXzXzChWcQjdCsWF3VyjXotZ0EZkRqcelhxPv8CsuGdjr8cQfTfWSkO4sS
 EfybzvL+qK9B9NrdjhBUbebSCVd/iLDaHepMx4l7G3zIW5ESvebV/F0
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

The buffer of the hid_device_event programs is allocated from
hid_connect() and freed from hid_disconnect(). But hid_connect() can
fail after allocating it, when the device has no listener, and nothing
frees it then: it is reused with its old size once the device is probed
again, maybe with longer reports.

Allocate it from hid_bpf_start_device() instead, once hid_hw_start()
succeeded, and free it from hid_bpf_stop_device(), once the kfuncs are
done with the device. hid_hw_start() fails, and stops the device, when
the allocation fails.

Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Reported-by: Xiang Mei <xmei5@asu.edu>
Closes: https://lore.kernel.org/r/20261130220315.659533-2-xmei5@asu.edu
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 16 ++++------------
 drivers/hid/hid-core.c             | 12 +++++-------
 include/linux/hid_bpf.h            |  8 ++------
 3 files changed, 11 insertions(+), 25 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 95ef35b3e55f..56e3825931dd 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -650,12 +650,14 @@ static const struct btf_kfunc_id_set hid_bpf_syscall_kfunc_set = {
 	.set   = &hid_bpf_syscall_kfunc_ids,
 };
 
-int hid_bpf_connect_device(struct hid_device *hdev)
+int hid_bpf_start_device(struct hid_device *hdev)
 {
 	bool need_to_allocate = false;
 	struct hid_bpf_ops *e;
 	int idx;
 
+	WRITE_ONCE(hdev->bpf.started, true);
+
 	idx = srcu_read_lock(&hdev->bpf.srcu);
 	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
 				 srcu_read_lock_held(&hdev->bpf.srcu)) {
@@ -672,12 +674,6 @@ int hid_bpf_connect_device(struct hid_device *hdev)
 
 	return hid_bpf_allocate_event_data(hdev);
 }
-EXPORT_SYMBOL_GPL(hid_bpf_connect_device);
-
-void hid_bpf_start_device(struct hid_device *hdev)
-{
-	WRITE_ONCE(hdev->bpf.started, true);
-}
 EXPORT_SYMBOL_GPL(hid_bpf_start_device);
 
 /* the kfuncs stop using the reports and the transport */
@@ -688,16 +684,12 @@ void hid_bpf_stop_device(struct hid_device *hdev)
 
 	WRITE_ONCE(hdev->bpf.started, false);
 	synchronize_srcu(&hdev->bpf.srcu);
-}
-EXPORT_SYMBOL_GPL(hid_bpf_stop_device);
 
-void hid_bpf_disconnect_device(struct hid_device *hdev)
-{
 	kfree(hdev->bpf.device_data);
 	hdev->bpf.device_data = NULL;
 	hdev->bpf.allocated_data = 0;
 }
-EXPORT_SYMBOL_GPL(hid_bpf_disconnect_device);
+EXPORT_SYMBOL_GPL(hid_bpf_stop_device);
 
 /* can be called more than once, hdev->bpf.srcu stays usable until hiddev_free() */
 void hid_bpf_destroy_device(struct hid_device *hdev)
diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 6caf0dcbc7d1..cab1c7d6b096 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2308,10 +2308,6 @@ int hid_connect(struct hid_device *hdev, unsigned int connect_mask)
 	int len;
 	int ret;
 
-	ret = hid_bpf_connect_device(hdev);
-	if (ret)
-		return ret;
-
 	if (hdev->quirks & HID_QUIRK_HIDDEV_FORCE)
 		connect_mask |= (HID_CONNECT_HIDDEV_FORCE | HID_CONNECT_HIDDEV);
 	if (hdev->quirks & HID_QUIRK_HIDINPUT_FORCE)
@@ -2412,8 +2408,6 @@ void hid_disconnect(struct hid_device *hdev)
 	if (hdev->claimed & HID_CLAIMED_HIDRAW)
 		hidraw_disconnect(hdev);
 	hdev->claimed = 0;
-
-	hid_bpf_disconnect_device(hdev);
 }
 EXPORT_SYMBOL_GPL(hid_disconnect);
 
@@ -2442,7 +2436,11 @@ int hid_hw_start(struct hid_device *hdev, unsigned int connect_mask)
 		}
 	}
 
-	hid_bpf_start_device(hdev);
+	error = hid_bpf_start_device(hdev);
+	if (error) {
+		hid_hw_stop(hdev);
+		return error;
+	}
 
 	return 0;
 }
diff --git a/include/linux/hid_bpf.h b/include/linux/hid_bpf.h
index 598f675f34e4..3a47420a0868 100644
--- a/include/linux/hid_bpf.h
+++ b/include/linux/hid_bpf.h
@@ -212,9 +212,7 @@ int dispatch_hid_bpf_raw_requests(struct hid_device *hdev,
 				  u64 source, bool from_bpf);
 int dispatch_hid_bpf_output_report(struct hid_device *hdev, __u8 *buf, u32 size,
 				   u64 source, bool from_bpf);
-int hid_bpf_connect_device(struct hid_device *hdev);
-void hid_bpf_disconnect_device(struct hid_device *hdev);
-void hid_bpf_start_device(struct hid_device *hdev);
+int hid_bpf_start_device(struct hid_device *hdev);
 void hid_bpf_stop_device(struct hid_device *hdev);
 void hid_bpf_destroy_device(struct hid_device *hid);
 int hid_bpf_device_init(struct hid_device *hid);
@@ -234,9 +232,7 @@ static inline int dispatch_hid_bpf_raw_requests(struct hid_device *hdev,
 						u64 source, bool from_bpf) { return 0; }
 static inline int dispatch_hid_bpf_output_report(struct hid_device *hdev, __u8 *buf, u32 size,
 						 u64 source, bool from_bpf) { return 0; }
-static inline int hid_bpf_connect_device(struct hid_device *hdev) { return 0; }
-static inline void hid_bpf_disconnect_device(struct hid_device *hdev) {}
-static inline void hid_bpf_start_device(struct hid_device *hdev) {}
+static inline int hid_bpf_start_device(struct hid_device *hdev) { return 0; }
 static inline void hid_bpf_stop_device(struct hid_device *hdev) {}
 static inline void hid_bpf_destroy_device(struct hid_device *hid) {}
 static inline int hid_bpf_device_init(struct hid_device *hid) { return 0; }

-- 
2.56.1

