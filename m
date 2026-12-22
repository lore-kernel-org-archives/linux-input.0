Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968201;
	b=KoPCAUgJmxfBwv+vCBRieO8/r/kUt1gcfFWXTXsKb2pCQeHb8RGe7g+Huc0gKe9wcI1e
	 gN1iveq0EFn/hJa6Mkutu+WG8pnhcH+MTOZDQPvH3uBDaiyVFvPqEA81xkSj5ugsBAKj3
	 szfvR4pZkxTrQ9Io7ueWJUoODrWH41XG/mK3gwZ33CP1uSW5SHa3Ecq5KcWmqG6cxGkMv
	 pxkkrCwsbBHvfwH29P6Q8+YEBK1+EjDSgqWbxCzHs6u5IphnsLdN+Kk/P3SlI69PLD84Y
	 +1/ohlje8C3j1N+V/1Ufx/jkOvAXhRseJqrCn+4B/V/nS3OZE98MhyHzSrlXblkYu7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968201;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MToumC2mmVJdKYYImc75HfFHn9YG53IWGLndorz08eQ=;
	b=UQhD2VCW2/2Dip6Pl8nEjvSUWoXrzgoFd7bS4VOcGwrZmk6E7GRKTNM7C4RdRl2rFpVi
	 NhytvHYyzidhtRV66zEwBCSz2hXrTYgIJTc7PYIlgqlCtix4U9pXTeqGs4NNETzwHWYzZ
	 OGCJF5JQDJWVg1SY3XhdjuBMGtLi8xDSTVYykUVBKPYjiQlFHB190zMMg7veO1X6EOPfg
	 QekRXS91BHeiDIj67m17PWK5vhddQqPSqAoeOzSaGBH1xjeLHx3tzjHsiOYtybAqBJ5ug
	 71Jg+FjzFnRFSMexbYK6AUboTjT37ufJU5Pq+YaAScCx97KO+bHPZh+CH5wI5UR8EKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiMMfFOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B62606A33F;
	Tue, 22 Dec 2026 19:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiMMfFOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FEBE1F00ACA;
	Tue, 22 Dec 2026 19:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968200;
	bh=MToumC2mmVJdKYYImc75HfFHn9YG53IWGLndorz08eQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QiMMfFOmNMcVomAFof/6tv7NiAij4gOaKlF9sBmboZgBHEu8nizgc9pFqfACALHd5
	 uiNA7OdiSZESxboT/AgXN+4Hi4WzxdbSnFcw91WOol2h2qbON/XMURu/M/Awpv2Pni
	 dnB/e2BfmGCLHH+PXuhb4SnAL8pgeUWxkVGcskXoN98PGsG9IOzX2iqnTSIx5leoo8
	 UIaRt0gV/GGUznuXSikRM8U0//kgrsXgEwBGHFNuBrMQSNVwwpx6lHxle3lrM1iPiS
	 1TtJqyosBUsXW9icVf3bmfFZYeGnQ68iMXgff0LnM168+nzWUM3uBsAuLu21r0U4kD
	 wsV/lNAomlJTA==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:56 +0100
Subject: [PATCH 05/20] HID: bpf: test a device event after attaching a
 program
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-5-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=3873;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=VIt9P3UMzn+wbVqAPqqztc+DjS1abUhjW/FRI5mO3IQ=;
 b=SxcgmX4/I3riUAeI3wCZqvo3FOkgPYxObT5ODbfqXZ0fkggMlRLpKc03YRJDG7uwtq0SZkkbB
 IfJQ0iem79iDsLbUujzhm9kSac8VzBA2MKchFUEimYVbVCuj15PjBmO
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Commit ff492a050bf4 ("HID: bpf: fix lockless race on device_data
allocation") ordered the publication of hdev->bpf.device_data after its
size, as hid_bpf_reg() allocates it while events may be dispatched.

That memory ordering can't be tested reliably. Add a KUnit test for the
path it touched instead: attaching a hid_device_event program to a
bound device allocates the buffer, and the next event reaches the
program with the report and the buffer size.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.h |  2 ++
 drivers/hid/bpf/hid_bpf_kunit.c    | 59 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 61 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.h b/drivers/hid/bpf/hid_bpf_dispatch.h
index d7c43dc5f556..2c2c98686f06 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.h
+++ b/drivers/hid/bpf/hid_bpf_dispatch.h
@@ -18,6 +18,8 @@ void __hid_bpf_ops_destroy_device(struct hid_device *hdev);
 int hid_bpf_reconnect(struct hid_device *hdev);
 
 /* kfuncs, also called from the KUnit tests */
+__u8 *hid_bpf_get_data(struct hid_bpf_ctx *ctx, unsigned int offset,
+		       const size_t rdwr_buf_size);
 struct hid_bpf_ctx *hid_bpf_allocate_context(unsigned int hid_id);
 void hid_bpf_release_context(struct hid_bpf_ctx *ctx);
 int hid_bpf_hw_request(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz,
diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index 5d122c988b00..7d7d4df71bca 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -219,6 +219,64 @@ static void hid_bpf_test_reg_unreg_destroy(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), 1);
 }
 
+struct hid_bpf_test_event {
+	int calls;
+	u32 allocated_size;
+	u32 size;
+	u8 report[2];
+};
+
+static int hid_bpf_test_device_event(struct hid_bpf_ctx *ctx, enum hid_report_type type,
+				     u64 source)
+{
+	struct hid_bpf_test_event *ev = kunit_get_current_test()->priv;
+	u8 *data = hid_bpf_get_data(ctx, 0, sizeof(ev->report));
+
+	ev->calls++;
+	ev->allocated_size = ctx->allocated_size;
+	ev->size = ctx->size;
+	if (data)
+		memcpy(ev->report, data, sizeof(ev->report));
+
+	return 0;
+}
+
+/*
+ * Attaching a hid_device_event program to a bound device allocates the
+ * buffer the dispatcher hands to the program, with its size.
+ */
+static void hid_bpf_test_device_event_after_reg(struct kunit *test)
+{
+	struct hid_bpf_test_event ev = {};
+	u8 buf[2] = { 1, 0x42 }; /* report ID, value */
+	size_t buf_size = sizeof(buf);
+	u32 size = sizeof(buf);
+	struct hid_bpf_ops *ops;
+	struct hid_device *hdev;
+	u8 *data;
+
+	hdev = hid_bpf_test_create_device(test);
+	test->priv = &ev;
+
+	ops = kunit_kzalloc(test, sizeof(*ops), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ops);
+	ops->hid_id = hdev->id;
+	ops->hid_device_event = hid_bpf_test_device_event;
+
+	KUNIT_ASSERT_EQ(test, 0, hid_bpf_reg(ops, NULL));
+
+	data = dispatch_hid_bpf_device_event(hdev, HID_INPUT_REPORT, buf, &buf_size,
+					     &size, 0, 0, false);
+	KUNIT_EXPECT_FALSE(test, IS_ERR_OR_NULL(data));
+
+	KUNIT_EXPECT_EQ(test, ev.calls, 1);
+	KUNIT_EXPECT_GE(test, ev.allocated_size, sizeof(buf));
+	KUNIT_EXPECT_EQ(test, ev.size, sizeof(buf));
+	KUNIT_EXPECT_MEMEQ(test, ev.report, buf, sizeof(buf));
+
+	hid_bpf_unreg(ops, NULL);
+}
+
 /* like init_srcu_struct() failing, which leaves the SRCU unusable */
 static int hid_bpf_test_device_init_fails(struct hid_device *hdev)
 {
@@ -242,6 +300,7 @@ static struct kunit_case hid_bpf_test_cases[] = {
 	KUNIT_CASE(hid_bpf_test_dispatch_after_destroy),
 	KUNIT_CASE(hid_bpf_test_reg_destroy_unreg),
 	KUNIT_CASE(hid_bpf_test_reg_unreg_destroy),
+	KUNIT_CASE(hid_bpf_test_device_event_after_reg),
 	{}
 };
 

-- 
2.56.1

