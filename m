Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968215;
	b=bZgxuGUFX6YwCeIgc20CP3f3SltCmOU6H268VKgms0t0v4ekHbEXJH0XvTJE5GvXi0Fv
	 EcM991VNNwJqqBkMdrls8XLulTfxobyIqZIy1+3oS28f7qspPgomIfpQiTxSiFzol4m2D
	 TklSgtd1zQxKg4FjPDsoWMUxX4tX837UTpeCRv0xALuSkCA63oGYiTrA+f2thEjMDr2a5
	 GC2votVWA7fsIqGsjpQIlYqhrMM77iZX+PIQjU/BHu/Mxhj5wtT0blajPSOhzpFGvGJut
	 y+NQqJL+YAC8yZC+QtVSi36kAKyhxvXB2eKgguJ3ckmZcR0wvEEuJb7KxJNKj/bwXdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968215;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kbbjiKyIERVkoCKsvl979h1ZdJS9n/xLYh8t03bZj28=;
	b=lNS8mAV/hHGIsHxjzrsG3IPgSDd2c4c0o4DUKezMygDU4/DeGzaAQe0ZH9Zt5jhpu+87
	 J2yaZuxrnuME5Fjsy4gd7Yns+HC3XRIcvDfRV3+S46HTsGPygDAVqQsnS9K2f1wvZb1iL
	 iZ0vAelpZz7F7j1ZpITKnUYKKmnVo3TqiepTXEcK3d0R8J21fmkrUqCWsG0EFP47DBMvJ
	 tdGcKakI3CCDQYJnECT1/3nVqqrq0EweLWnqU+gciMdiNcACQNc+/K62ITux/6At/Swie
	 q3y7YZ3oTgOBivZ1o+uIM9AgfLzFFFxMsTvxQYj/iuqCmgxUHq0Mr6viOz5E1m3unug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhNMG124;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5BD606A31A;
	Tue, 22 Dec 2026 19:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhNMG124
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E7F1F000DD;
	Tue, 22 Dec 2026 19:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968214;
	bh=kbbjiKyIERVkoCKsvl979h1ZdJS9n/xLYh8t03bZj28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GhNMG124B/vAqTVXWnlhhUtMPjssnDXX8rw5Rvd0BPcqjoUKYk1eb9xQTHrR6Pprt
	 zf0G73w2Fiwa1d4YKV7eIPhWuM+A2U29p5wXJxmZYYacn3Fnxs0cRky7v/MKlTBZ22
	 4+jEkvPX/ga0BuSe/WlVkidikEnbCT/ppi+JnJRKgJHH6ZmrSg8P/F3oxrrUlMARbW
	 rppzH28YVo2A7zOTXjNpRW7qVa4c7r3WD5RLzW+NB68Df6barBBarDstFIA1yArW1O
	 PaUnv3ybi6n8AsdEM0DwP2kc00HpABK0QED/qBfif0XUpyRIwfllxaysYTJzBIZxNA
	 EZMgHWDge+tUA==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:01 +0100
Subject: [PATCH 10/20] HID: bpf: test the kfuncs on an unbound device in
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-10-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=3457;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=xS5oh7Vwnm9Bfi78zIjO/8Hzvzv+a5fCimDdA6T7Sak=;
 b=OpB9tCEQQxTEjVhX6+1BEeBan8MdF1yB/3niKnIaHKDj0ibxZEDzMtAqqyTbO9rXNlwhIaWlz
 Bb7NYIEGNsTDpMhrxKmzpMZgxsrwYsZ32a3V2xt5LdoTeJNelXhUogP
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Add a KUnit test unbinding the driver of a device a HID-BPF context is
taken on: hid_bpf_hw_request(), hid_bpf_hw_output_report() and
hid_bpf_try_input_report() must fail with -ENODEV until a driver is
bound again, then hid_bpf_hw_request() works again.

In sequence, the reports are already freed and cleared when the kfuncs
run: without the check, they fail with -EINVAL instead. The race with
the unbind itself is covered by the selftests.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.h |  3 +++
 drivers/hid/bpf/hid_bpf_kunit.c    | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.h b/drivers/hid/bpf/hid_bpf_dispatch.h
index 2c2c98686f06..410ba394856c 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.h
+++ b/drivers/hid/bpf/hid_bpf_dispatch.h
@@ -24,6 +24,9 @@ struct hid_bpf_ctx *hid_bpf_allocate_context(unsigned int hid_id);
 void hid_bpf_release_context(struct hid_bpf_ctx *ctx);
 int hid_bpf_hw_request(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz,
 		       enum hid_report_type rtype, enum hid_class_request reqtype);
+int hid_bpf_hw_output_report(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz);
+int hid_bpf_try_input_report(struct hid_bpf_ctx *ctx, enum hid_report_type type, u8 *buf,
+			     const size_t buf__sz);
 
 struct bpf_prog;
 
diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index 810e3ada7183..200aa427603b 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -368,6 +368,41 @@ static void hid_bpf_test_hw_request_after_destroy(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ret, -ENODEV);
 }
 
+/*
+ * Unbinding the driver stops the transport and frees the reports: the
+ * kfuncs must refuse the device until a driver is bound again.
+ */
+static void hid_bpf_test_kfuncs_after_unbind(struct kunit *test)
+{
+	struct hid_bpf_ctx *ctx;
+	struct hid_device *hdev;
+	u8 buf[2] = { 1 }; /* report ID */
+
+	hdev = hid_bpf_test_create_device(test);
+
+	ctx = hid_bpf_allocate_context(hdev->id);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, hid_bpf_test_release_context, ctx));
+
+	device_release_driver(&hdev->dev);
+	KUNIT_ASSERT_NULL(test, hdev->driver);
+
+	KUNIT_EXPECT_EQ(test, -ENODEV,
+			hid_bpf_hw_request(ctx, buf, sizeof(buf), HID_FEATURE_REPORT,
+					   HID_REQ_GET_REPORT));
+	KUNIT_EXPECT_EQ(test, -ENODEV, hid_bpf_hw_output_report(ctx, buf, sizeof(buf)));
+	KUNIT_EXPECT_EQ(test, -ENODEV,
+			hid_bpf_try_input_report(ctx, HID_INPUT_REPORT, buf, sizeof(buf)));
+
+	KUNIT_ASSERT_EQ(test, 1, device_attach(&hdev->dev));
+	KUNIT_ASSERT_NOT_NULL(test, hdev->driver);
+
+	KUNIT_EXPECT_EQ(test, 2, hid_bpf_hw_request(ctx, buf, sizeof(buf), HID_FEATURE_REPORT,
+						    HID_REQ_GET_REPORT));
+	KUNIT_EXPECT_EQ(test, buf[1], HID_BPF_TEST_FEATURE_VALUE);
+}
+
 /* like init_srcu_struct() failing, which leaves the SRCU unusable */
 static int hid_bpf_test_device_init_fails(struct hid_device *hdev)
 {
@@ -396,6 +431,7 @@ static struct kunit_case hid_bpf_test_cases[] = {
 	KUNIT_CASE(hid_bpf_test_destroy_attached),
 	KUNIT_CASE(hid_bpf_test_srcu_outlives_destroy),
 	KUNIT_CASE(hid_bpf_test_hw_request_after_destroy),
+	KUNIT_CASE(hid_bpf_test_kfuncs_after_unbind),
 	{}
 };
 

-- 
2.56.1

