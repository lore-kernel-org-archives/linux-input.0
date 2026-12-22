Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968243;
	b=JBf/9BK91Q44De6kLoZk8fZyLBVh1Jo1XSPfH0vHL9llh+iwbGt/xqIHXQ2tt6w5QIfX
	 wBIjz2Y76P+0GceCio5CKWXTNtcYwWa6Q+eT6ZIMEhVRAMqQSFAL/j9lm43e4YHlafWHp
	 E0m/zoohVVvXj7+uFRQ56eZ94Qp4Fb6PVj8DFS2fNidqrKbzhm5N6KIXK0cucEmcp/IMK
	 b5QKnPL2z1YdXsmQ+b89fjsZSrB5hwH00367k/Tr0mlhAsKzjEardoAJiITT+zmKAhjB7
	 VSAzOjmWziQDmq5IF2VhYpo6L0q2Ej1u8KaCd0Hp4QFVCuMX2vYMCeS4f63XCdvcV+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968243;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CC/YoKXmYzkvefVXD7Qmfso+sEdmR1l4+0wFURnFc08=;
	b=MnBK/0iWyEp7RYjS8yW3md3Qzw5DMXqtJlqMyMYk9VYfWKRXMKshep2S4rE66evxBtZV
	 V/3h288eVmzvgQ2LIgVl8HVLt7ANc1vCmXsybGzWCxqV1ggHmvu0AdS/gyfFJK6kTB5Pr
	 KMiluixfYGDoCOS+h4+krZq+GZnp6uhdJIOKsUBK43Csg77oKQuIIMgb7yIS5rvyNdT2y
	 t8Plbo5dtnpod3VSAwFqCLPEt3AJ8gyVeww6sAuOS9O6mCjbIvJhv4pXDdAc/z6emzuiQ
	 T5q63JlygpbrxTB1KewrD32D4jAQbChh8VSBlHLxSp4frv9NUUbd47R10dh1FL2yA1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjbtoDoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2757E606A336;
	Tue, 22 Dec 2026 19:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjbtoDoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B075E1F000D9;
	Tue, 22 Dec 2026 19:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968243;
	bh=CC/YoKXmYzkvefVXD7Qmfso+sEdmR1l4+0wFURnFc08=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CjbtoDoGsbHh8LJoUG4HS9X7AAY5FWkxEYI7F1Zvh+QfHHobOCnbnAJ/HrJImzwA5
	 x3WsguCddpRcydmRzgm4QsgMVQRezlu1bgqzg+Yri7CRBmhs3gmV3YJjynTkzrdzYc
	 vqE0th8MxHq64rr1ilYgRhQiRhmm1ctN4jNRjMATzMnflfLtQ3Ki3MSSDyE/VehcBT
	 K7KDvAo634AtOzyVUJmCWLmU/1FeENU4x0Gah9WcWyuxHz6Q1Btu3uAuWqvqN2TsYo
	 2cR2XvjVSCD84W+qBikIBXbIF6kV6kYH3tHKrpKguF3MuybeC53jD2rVgGKYlHgs5/
	 2DcmOsNx+K9hQ==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:11 +0100
Subject: [PATCH 20/20] HID: bpf: test the device event buffer lifetime in
 KUnit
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-20-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=5159;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=RqfkCG3FOCJEgofM1UDKfajkqw9DToYx3ATknhIxfYM=;
 b=ohzUUu9QZIjB6NSKUTOhgt8ZumMJaSeRikGLRbFt7+F7ERLi5Q4ldzLjTYt2/J1aqKJyJI8eL
 VzHyTG37jPlD5ro9bWhlvm9fVQ6afwz10HgPz6NJAsPpx5Jt6cbIm3v
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Add KUnit tests for the buffer the hid_device_event programs work on:

- hid_bpf_test_event_data_lifetime: attached to a bound device, the
  buffer is sized from the longest report, freed on unbind, allocated
  again on bind, and freed with the last program;

- hid_bpf_test_event_data_unbound: attached to an unbound device, there
  is no buffer until the device is bound;

- hid_bpf_test_event_data_not_needed: other programs don't get one;

- hid_bpf_test_event_data_reg_fails: a refused registration leaves no
  buffer behind.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_kunit.c | 109 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index 1704adc7ecb6..0f0128fff4d2 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -408,6 +408,111 @@ static void hid_bpf_test_kfuncs_after_unbind(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, buf[1], HID_BPF_TEST_FEATURE_VALUE);
 }
 
+static int hid_bpf_test_noop_event(struct hid_bpf_ctx *ctx, enum hid_report_type type,
+				   u64 source)
+{
+	return 0;
+}
+
+static struct hid_bpf_ops *hid_bpf_test_event_ops(struct kunit *test, struct hid_device *hdev)
+{
+	struct hid_bpf_ops *ops;
+
+	ops = kunit_kzalloc(test, sizeof(*ops), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ops);
+	ops->hid_id = hdev->id;
+	ops->hid_device_event = hid_bpf_test_noop_event;
+
+	return ops;
+}
+
+/* report ID and value, the longest report of hid_bpf_test_rdesc */
+#define HID_BPF_TEST_REPORT_LEN 2
+
+/* size of the device event buffer, 0 without one */
+static u32 hid_bpf_test_event_data_size(struct hid_device *hdev)
+{
+	struct hid_bpf_event_data *event_data;
+	u32 size = 0;
+	int idx;
+
+	idx = srcu_read_lock(&hdev->bpf.srcu);
+	event_data = srcu_dereference(hdev->bpf.event_data, &hdev->bpf.srcu);
+	if (event_data)
+		size = event_data->size;
+	srcu_read_unlock(&hdev->bpf.srcu, idx);
+
+	return size;
+}
+
+/*
+ * The device event buffer follows the reports: there while the device is
+ * bound and a hid_device_event program is attached, holding the longest
+ * report.
+ */
+static void hid_bpf_test_event_data_lifetime(struct kunit *test)
+{
+	struct hid_device *hdev = hid_bpf_test_create_device(test);
+	struct hid_bpf_ops *ops = hid_bpf_test_event_ops(test, hdev);
+
+	KUNIT_ASSERT_EQ(test, 0, hid_bpf_reg(ops, NULL));
+	KUNIT_EXPECT_GE(test, hid_bpf_test_event_data_size(hdev), HID_BPF_TEST_REPORT_LEN);
+
+	device_release_driver(&hdev->dev);
+	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
+
+	KUNIT_EXPECT_EQ(test, 1, device_attach(&hdev->dev));
+	KUNIT_EXPECT_GE(test, hid_bpf_test_event_data_size(hdev), HID_BPF_TEST_REPORT_LEN);
+
+	hid_bpf_unreg(ops, NULL);
+	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
+}
+
+/* no reports to size the buffer from: no buffer until there are */
+static void hid_bpf_test_event_data_unbound(struct kunit *test)
+{
+	struct hid_device *hdev = hid_bpf_test_create_device(test);
+	struct hid_bpf_ops *ops = hid_bpf_test_event_ops(test, hdev);
+
+	device_release_driver(&hdev->dev);
+
+	KUNIT_ASSERT_EQ(test, 0, hid_bpf_reg(ops, NULL));
+	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
+
+	KUNIT_EXPECT_EQ(test, 1, device_attach(&hdev->dev));
+	KUNIT_EXPECT_GE(test, hid_bpf_test_event_data_size(hdev), HID_BPF_TEST_REPORT_LEN);
+
+	hid_bpf_unreg(ops, NULL);
+}
+
+/* only hid_device_event programs need the buffer */
+static void hid_bpf_test_event_data_not_needed(struct kunit *test)
+{
+	struct hid_device *hdev = hid_bpf_test_create_device(test);
+	struct hid_bpf_ops *ops = hid_bpf_test_event_ops(test, hdev);
+
+	ops->hid_device_event = NULL;
+	ops->hid_hw_request = hid_bpf_test_hw_request;
+
+	KUNIT_ASSERT_EQ(test, 0, hid_bpf_reg(ops, NULL));
+	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
+
+	hid_bpf_unreg(ops, NULL);
+}
+
+/* a refused registration leaves no buffer behind */
+static void hid_bpf_test_event_data_reg_fails(struct kunit *test)
+{
+	struct hid_device *hdev = hid_bpf_test_create_device(test);
+	struct hid_bpf_ops *ops = hid_bpf_test_event_ops(test, hdev);
+
+	/* only the HID-BPF part: the device stays on the bus */
+	hid_bpf_destroy_device(hdev);
+
+	KUNIT_ASSERT_EQ(test, -ENODEV, hid_bpf_reg(ops, NULL));
+	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
+}
+
 /* like init_srcu_struct() failing, which leaves the SRCU unusable */
 static int hid_bpf_test_device_init_fails(struct hid_device *hdev)
 {
@@ -437,6 +542,10 @@ static struct kunit_case hid_bpf_test_cases[] = {
 	KUNIT_CASE(hid_bpf_test_srcu_outlives_destroy),
 	KUNIT_CASE(hid_bpf_test_hw_request_after_destroy),
 	KUNIT_CASE(hid_bpf_test_kfuncs_after_unbind),
+	KUNIT_CASE(hid_bpf_test_event_data_lifetime),
+	KUNIT_CASE(hid_bpf_test_event_data_unbound),
+	KUNIT_CASE(hid_bpf_test_event_data_not_needed),
+	KUNIT_CASE(hid_bpf_test_event_data_reg_fails),
 	{}
 };
 

-- 
2.56.1

