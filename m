Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968198;
	b=aXfG1lu+Gcj5FlrXKhIK67ZrnxQiB4oI1jrx5aflN5o/ZuX62UdrZcZteROs7+PM6F7l
	 K4BQdQR0pvnKQFcBk1Ppvz/cf2KSKDKmEe+jt93gwwh6M2QIZ5FBxHy66MkssJ9lV1C0Y
	 AFjS+NOhLBe/+RDxdUgMnQNTI6AB2fSyQZzX8OfOpO8kNpI5nRYA1gxWsIH+m/kptwxbl
	 Fvo5cMRUiHAw/gbTI9C3jpAE4PVuMGDyRZwoKQYIR+iZVg3lB8N0jXdUIQpuypIEHzZnv
	 EfInDFQ6Vwc/rcnHysEgkyQ0EJOC3TQSEdVkDLnM6bYRTc8sKFSKES6fmgl4piRCx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968198;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/lwBFFcfo6HEXGKnagB43Q+KbHf5hk1XnVBug0r0m0U=;
	b=xi0/Lrhnw5f5A5ubu20mCGkGVcKF3OkxqGZQ32ExmdmbH4ly9tmQwuuSceKgo8l/lYY1
	 HKGAO9IqKJWPVTq3jMLc81O6VVWXPHzm2a5L2yBEkcNzynpVe6fNy6Uhj+QG+2br5SNFz
	 vN+7a+1XP/1AV/X8fzKaf5XWuNzDGPFagPT5yTJaUdXnRFcEeZPQAGvNMz/cSKE9aqXOx
	 6TSguFHStrcfdM71UXcbQos+F/bY4XMFnxgcO3jYHyJMAPC1qnUmL/AK/HEGmoyjmhmCE
	 Ow2ZYmBKGl36qLI+fnHweJqi9CL0tAa1CyrzR79ap/xpxhQy8k7rgfEsLqxx8YoJfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA8OWpvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB21606A6A3;
	Tue, 22 Dec 2026 19:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA8OWpvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE551F000D9;
	Tue, 22 Dec 2026 19:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968197;
	bh=/lwBFFcfo6HEXGKnagB43Q+KbHf5hk1XnVBug0r0m0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fA8OWpvQwwsPL8fsezRvN15LmEZZE9H3GfClOgEnLDj+Hbh9FSBH7mJo22IJ7OeMO
	 AcHJ+2ExbhhFsT1mr5RklqQuqVuPwiQRAfbJ4yu/eY/wDuBVQqssgOM9YF4SaSDiN2
	 iAqUwEdDSTN8gBMWOGArDv6yciPfqCXVUuCXQmOHwgupwsQ1WddFy5LTK0w9hhZlo1
	 XzXlaPfMs+gOYGcCSeB83mNIYE9XDC85B+w8Wr4Q3PL/vMAXvrrvO2JE4RnIfrzEWa
	 ayQslQ8ft2eO17rsq+X9teLt2YJRN4HRltQECaN1gGNVWNtfJjWLaHCbjBawbZkr2n
	 X3JkZduqlo1Dg==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:55 +0100
Subject: [PATCH 04/20] HID: bpf: test hid_bpf_unreg() and
 hid_destroy_device() in both orders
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-4-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=3106;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=1ebwadLq+SheRRneD/YgB5+l+Zc7vxvA/qGs63Ek57E=;
 b=RgRqCjDPR6jx3dKdedOvuafjxV/5Ry4YkNoCwQPsaYYW3kFcE0LFdTQJd3+Hx8Dc6EcPAWx/G
 al64rGWNxUOD4OtsBEb7afbvUgWkfU8+Fm1FPdA4iMDBSORtl5lcPw4
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Commit 9cdc7e6dc7a9 ("HID: bpf: serialize device reference release in
struct_ops destroy path") made sure the registration reference on the
device is dropped only once, by hid_bpf_unreg() or by
hid_destroy_device(), when both race.

Add KUnit tests for the two orders, unreg then destroy and destroy then
unreg: in both, the device must be left with only the reference the
test holds. They don't reproduce the race itself, which needs the
destroy path to run between the unlocked read of ops->hdev and the lock
in hid_bpf_unreg().

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_kunit.c | 52 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index 745bbad6d246..5d122c988b00 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -169,6 +169,56 @@ static void hid_bpf_test_dispatch_after_destroy(struct kunit *test)
 							  &buf_size, &size, 0, 0, false));
 }
 
+KUNIT_DEFINE_ACTION_WRAPPER(hid_bpf_test_put_device, put_device, struct device *);
+
+/*
+ * A device with a registered program, and a reference of ours: the device
+ * stays allocated after hid_destroy_device(), and must be left with only
+ * that reference once the program is unregistered and the device destroyed.
+ */
+static struct hid_bpf_ops *hid_bpf_test_reg_pinned(struct kunit *test)
+{
+	struct hid_bpf_ops *ops;
+	struct hid_device *hdev;
+
+	hdev = hid_bpf_test_create_device(test);
+
+	ops = kunit_kzalloc(test, sizeof(*ops), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ops);
+	ops->hid_id = hdev->id;
+
+	get_device(&hdev->dev);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, hid_bpf_test_put_device, &hdev->dev));
+
+	KUNIT_ASSERT_EQ(test, 0, hid_bpf_reg(ops, NULL));
+	KUNIT_ASSERT_PTR_EQ(test, ops->hdev, hdev);
+
+	return ops;
+}
+
+static void hid_bpf_test_reg_destroy_unreg(struct kunit *test)
+{
+	struct hid_bpf_ops *ops = hid_bpf_test_reg_pinned(test);
+	struct hid_device *hdev = ops->hdev;
+
+	kunit_release_action(test, hid_bpf_test_destroy_device, hdev);
+	hid_bpf_unreg(ops, NULL);
+
+	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), 1);
+}
+
+static void hid_bpf_test_reg_unreg_destroy(struct kunit *test)
+{
+	struct hid_bpf_ops *ops = hid_bpf_test_reg_pinned(test);
+	struct hid_device *hdev = ops->hdev;
+
+	hid_bpf_unreg(ops, NULL);
+	kunit_release_action(test, hid_bpf_test_destroy_device, hdev);
+
+	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), 1);
+}
+
 /* like init_srcu_struct() failing, which leaves the SRCU unusable */
 static int hid_bpf_test_device_init_fails(struct hid_device *hdev)
 {
@@ -190,6 +240,8 @@ static struct kunit_case hid_bpf_test_cases[] = {
 	KUNIT_CASE(hid_bpf_test_device),
 	KUNIT_CASE(hid_bpf_test_alloc_failure),
 	KUNIT_CASE(hid_bpf_test_dispatch_after_destroy),
+	KUNIT_CASE(hid_bpf_test_reg_destroy_unreg),
+	KUNIT_CASE(hid_bpf_test_reg_unreg_destroy),
 	{}
 };
 

-- 
2.56.1

