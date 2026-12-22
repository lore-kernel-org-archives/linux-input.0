Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968212;
	b=n+0H0KPV9nLmVbpCY66c6M361lPlJlUkKhQUhyLXoTg0jRpeVGbG13W1w0KJAMWmR07q
	 5hIgPD+D4zqzGet1td4R9bLvG4vXU5C2vTAjokto0Wt7Fw7Z3BMJOvBa1uyDnGB4zQWsW
	 pvpz04GjTox5TtzoEq6SiNfyRMMEvSzizMzbaVbBJ/VGKd+dJamJXVeZkD1mgxKr5kMpV
	 uRMnei7piOGaY64p4h81Rf5sZZ+7Lyyd/EoBalLc2PZIEjzdiDO4D1YAG+vbmQMPeLKte
	 0vPHPt30gxjCIwxk9VHqY3NwwiDQVl3YpIKhZ6322ZUNF3Ov/AyEXucUkkUfDM07bdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968212;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Vu8uP3+4xacJbmH0W+CFJJSAv2T0ehgAV1/TFuJDm4E=;
	b=gao8hvgmOxakMa3hS8IZS1IIwxr5WKR325x2EBY1+3RuBirjiOaScXB5iGJZiR8o7JgH
	 6BXGbP5WpppRP4Oe9FdykIgVLlOtbLSsdZEr+z8OXwBs+V+iseKddq6pLNvocik439q8s
	 PJYXIvG7qgPO9lUdAaqF/29CP3MTVRFsUSSxqa6QCQPyXis67/NLRAoN8sYk4fld/AXiL
	 035pvCx9ODAJDlGR/WwO9QDcKSYZKKG+iHwWGP884aslcEy3aJF2OgyBWQ4xzpr9GG/Qy
	 TtX+F0HdVDCvcyPn1FfEHRyHI/zWdcSf+wUbX2g/iPD/6eANqamPHQiylGJiKqN5Yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aggMkzi3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A60606A692;
	Tue, 22 Dec 2026 19:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aggMkzi3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D399D1F000DA;
	Tue, 22 Dec 2026 19:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968212;
	bh=Vu8uP3+4xacJbmH0W+CFJJSAv2T0ehgAV1/TFuJDm4E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aggMkzi3oN/KWhb/QoT4cXf6xWMANnCCmi1tyFy64MV9BJ+uvAyWWb/A1LdJQsOuX
	 /kcVDcpvYJzYXzjpFxPoLg7kZ+sNvxkVUgG5oWB/5RqRqZUyVABIfh07xGJtPVrYFP
	 b8y6GdwqWqo208YJEn0y2yt8PInqOZ3Kej0i9nQCjKfWXi0WaudqVxo07iikHNalZI
	 i/x0APmjuAN7yDUsgn1A4t4mvBFCkaKuRUvjx2AltdXqjj7sn4Z+4DZ7LHCyq986Nm
	 nWqZJnor5LrFa+fdIu6RMhXdf86pSVuVpAlUSi8hzLurBcKL9cB9BuKeOVrCXUhzg6
	 PMtGZ66+BC3Yg==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:00 +0100
Subject: [PATCH 09/20] HID: bpf: test the device lifetime in KUnit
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-9-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=4428;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=C8rxh8P0Iq9Tio418hxXn39F8Dgn8DpWlh1Kpe5YKU0=;
 b=pGCmKw+42vyGJFzYg9U18XTlrak0cUSk+6nc0i/7l6hLBkkX5CbgNC2Qfek/4sMBSUC+zSpJ+
 FyYuE/NmLaMBA1JyfdmGveT6zXQP8hl7tuhqNQSRxVLxUxJkTWiUQP5
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

A HID-BPF user can hold the hid_device across hid_destroy_device(): a
struct_ops registration that found the device just before, or a HID-BPF
context taken by a sleepable program. Add KUnit tests for these, doing
in sequence what such users can only do by racing the device removal:

- register a BPF program while the device is being removed
- with a program attached, calling twice hid_bpf_destroy_device()
- with a context pinning the device after hid_destroy_device(),
  hdev->bpf.srcu must still be usable
- hid_bpf_hw_request() on a destroyed device must fail with -ENODEV

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_kunit.c | 95 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index 7d7d4df71bca..810e3ada7183 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -277,6 +277,97 @@ static void hid_bpf_test_device_event_after_reg(struct kunit *test)
 	hid_bpf_unreg(ops, NULL);
 }
 
+static int hid_bpf_test_hw_request(struct hid_bpf_ctx *ctx, unsigned char reportnum,
+				   enum hid_report_type rtype, enum hid_class_request reqtype,
+				   u64 source)
+{
+	return 0;
+}
+
+/*
+ * hid_destroy_device() calls hid_bpf_destroy_device() before
+ * hid_destroy_device(), which removes the device from the bus: in between,
+ * hid_bpf_reg() still finds the device. It must refuse it.
+ */
+static void hid_bpf_test_reg_after_destroy(struct kunit *test)
+{
+	struct hid_bpf_ops *ops;
+	struct hid_device *hdev;
+	int err;
+
+	hdev = hid_bpf_test_create_device(test);
+
+	ops = kunit_kzalloc(test, sizeof(*ops), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ops);
+	ops->hid_id = hdev->id;
+	ops->hid_hw_request = hid_bpf_test_hw_request;
+
+	/* only the HID-BPF part: the device stays on the bus */
+	hid_bpf_destroy_device(hdev);
+
+	err = hid_bpf_reg(ops, NULL);
+	KUNIT_EXPECT_EQ(test, err, -ENODEV);
+	KUNIT_EXPECT_NULL(test, ops->hdev);
+
+	if (!err)
+		hid_bpf_unreg(ops, NULL);
+}
+
+/*
+ * hid_bpf_destroy_device() drops the references of the attached programs:
+ * called again, like hid_destroy_device() does at the end of this test,
+ * it must not drop them twice.
+ */
+static void hid_bpf_test_destroy_attached(struct kunit *test)
+{
+	struct hid_bpf_ops *ops;
+	struct hid_device *hdev;
+	unsigned int refs;
+
+	hdev = hid_bpf_test_create_device(test);
+
+	ops = kunit_kzalloc(test, sizeof(*ops), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ops);
+	ops->hid_id = hdev->id;
+	ops->hid_hw_request = hid_bpf_test_hw_request;
+
+	KUNIT_ASSERT_EQ(test, 0, hid_bpf_reg(ops, NULL));
+
+	hid_bpf_destroy_device(hdev);
+	refs = kref_read(&hdev->dev.kobj.kref);
+
+	hid_bpf_destroy_device(hdev);
+	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), refs);
+
+	hid_bpf_unreg(ops, NULL);
+}
+
+/*
+ * A dispatcher checks hdev->bpf.destroyed under hdev->bpf.srcu: the SRCU
+ * must stay usable as long as the device is pinned, and show it destroyed.
+ */
+static void hid_bpf_test_srcu_outlives_destroy(struct kunit *test)
+{
+	struct hid_bpf_ctx *ctx = hid_bpf_test_destroy_pinned(test);
+	struct hid_device *hdev = (struct hid_device *)ctx->hid;
+	int idx;
+
+	idx = srcu_read_lock(&hdev->bpf.srcu);
+	KUNIT_EXPECT_TRUE(test, READ_ONCE(hdev->bpf.destroyed));
+	srcu_read_unlock(&hdev->bpf.srcu, idx);
+}
+
+static void hid_bpf_test_hw_request_after_destroy(struct kunit *test)
+{
+	struct hid_bpf_ctx *ctx = hid_bpf_test_destroy_pinned(test);
+	u8 buf[2] = { 1 }; /* report ID */
+	int ret;
+
+	ret = hid_bpf_hw_request(ctx, buf, sizeof(buf), HID_FEATURE_REPORT,
+				 HID_REQ_GET_REPORT);
+	KUNIT_EXPECT_EQ(test, ret, -ENODEV);
+}
+
 /* like init_srcu_struct() failing, which leaves the SRCU unusable */
 static int hid_bpf_test_device_init_fails(struct hid_device *hdev)
 {
@@ -301,6 +392,10 @@ static struct kunit_case hid_bpf_test_cases[] = {
 	KUNIT_CASE(hid_bpf_test_reg_destroy_unreg),
 	KUNIT_CASE(hid_bpf_test_reg_unreg_destroy),
 	KUNIT_CASE(hid_bpf_test_device_event_after_reg),
+	KUNIT_CASE(hid_bpf_test_reg_after_destroy),
+	KUNIT_CASE(hid_bpf_test_destroy_attached),
+	KUNIT_CASE(hid_bpf_test_srcu_outlives_destroy),
+	KUNIT_CASE(hid_bpf_test_hw_request_after_destroy),
 	{}
 };
 

-- 
2.56.1

