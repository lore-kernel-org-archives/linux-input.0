Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968195;
	b=tHDHGAP//CXT2kZ1927ggmk49qCExX3LqYpsKqzJ1PfTFcu1cdlulkH2ioYJp0QIieLS
	 DJMdnKwKMQdeIN5x7xemTC5Zqe/tEuRaMRgVW1ntC4krfeA44qpPbQdKtR78ZwknIH2Ns
	 wm8bv8qjCYaAaFuMJ7j1Go0sidzr9VYAMMnWovrqfBON4E37xKh55pd2Cs7o9PmGi38Nc
	 MrhE8MkCU3Fg2IyT9ax3zV2LSlLE5UZkqBM8tzM1h2CcHMvpUDmgBYqAI4NRtaJXwnmnO
	 3dHqyNmXhMleZaKhO9kG6DSPkB0xHEAGukr2xYkedOfExjzk7S25VflZM15QMwJUlfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968195;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+mi3z6nyQCWF7Qp9hixW+AKU1pLvdX8rAFAZ9QqWtDo=;
	b=ULufWs4K+WdCzpkde/hJrbnepxwIMnJg3YyEt50PS0eP2MZeI5pGlDpZKfUxslp9h26d
	 PLzl8AGf2kNuG2d0jt6KbS8oi+PXhST+ebVcPjujZ2PHHv3G7NaKXwnBrocbj8L4dyg5r
	 ensJl2w4WkpbKw/5jyASp52q31lbE7d0gJzMMuppt0CmtirQvm24yJeAYJBWTC+qjs9/H
	 EpsJzCE7DhH5dVzrtmEm2zoAD63BVv4CuQCz0sA6Kck+pZ4SaBdaL1H7k1AetJC7iFUSy
	 +SIOcjNWgmhkOELOMvmZNxGPxUV2QDzVi4YYaYG9Q1toCODvWDxKAPJca5HJxZCGUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlIsM3+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC25F606A685;
	Tue, 22 Dec 2026 19:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlIsM3+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA171F000DA;
	Tue, 22 Dec 2026 19:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968194;
	bh=+mi3z6nyQCWF7Qp9hixW+AKU1pLvdX8rAFAZ9QqWtDo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GlIsM3+aL61ejVNBzz7WsKSqAVTZ2U9lMyF0ka1WnwLcanRCtFSpIjyA1o2AVlfF7
	 VX3ae3/h1HKGoBtGbAJM7jnbcAYpDG07bobvLX5sLKesg8hNWvLx8HlnVS67FuAd6Z
	 Vl8bwCmD73k5w+MdyMI8i12kZRg/jEfF3bq3BWMRGC7YkCqueUsqB+Z1vPovqwwpjB
	 6dGvNOX1k82nBWpbuGxHUhTZEqkKTjLS7k0GxhljFiQ+UkZzgncRW3DI9TMJH3yKFK
	 KYt5PG3I9WK1xNz4zNZFuATBU6e/O6h3sXL+wetZY1R1PLfFGL/YFOhn52327rfQHh
	 Abdq6GtsISxYg==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:54 +0100
Subject: [PATCH 03/20] HID: bpf: test the dispatchers on a destroyed device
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-3-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=2855;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=Xy/LA+mwdm8LbEeR/+cWZwl5TgNsI8T/bCtz84fdMIs=;
 b=YpmUXN6yxRczXTe/eSMmExxwZk2K00PK1SS5p8BNsEypl62bG1q25USAlBLJpc4dagK2AyNJ+
 24L5VAhsElQAWl/v3/Ypd5Ouylbti70KYfflr7m7lQmlpGET/qcel98
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Commit 578e1b96fad7 ("HID: bpf: abort dispatch if device destroyed")
made the three HID-BPF dispatchers return -ENODEV once the device is
destroyed, instead of using hdev->bpf.srcu after its cleanup.

Add a KUnit test calling them through a HID-BPF context that pins the
device across hid_destroy_device(), so this stays fixed when the
destroyed check and the SRCU lifetime change.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_kunit.c | 43 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index f5f11b6fe038..745bbad6d246 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -127,6 +127,48 @@ static void hid_bpf_test_device(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, buf[1], HID_BPF_TEST_FEATURE_VALUE);
 }
 
+/*
+ * A HID-BPF context holds a reference on the device, like a sleepable
+ * program racing the device removal: the hid_device stays allocated after
+ * hid_destroy_device(), only its HID-BPF and bus parts are torn down.
+ */
+static struct hid_bpf_ctx *hid_bpf_test_destroy_pinned(struct kunit *test)
+{
+	struct hid_bpf_ctx *ctx;
+	struct hid_device *hdev;
+
+	hdev = hid_bpf_test_create_device(test);
+
+	ctx = hid_bpf_allocate_context(hdev->id);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, hid_bpf_test_release_context, ctx));
+
+	kunit_release_action(test, hid_bpf_test_destroy_device, hdev);
+
+	return ctx;
+}
+
+/* the dispatchers must not run on a destroyed device */
+static void hid_bpf_test_dispatch_after_destroy(struct kunit *test)
+{
+	struct hid_bpf_ctx *ctx = hid_bpf_test_destroy_pinned(test);
+	struct hid_device *hdev = (struct hid_device *)ctx->hid;
+	u8 buf[2] = { 1 }; /* report ID */
+	size_t buf_size = sizeof(buf);
+	u32 size = sizeof(buf);
+
+	KUNIT_EXPECT_EQ(test, -ENODEV,
+			dispatch_hid_bpf_raw_requests(hdev, 1, buf, sizeof(buf),
+						      HID_FEATURE_REPORT,
+						      HID_REQ_GET_REPORT, 0, false));
+	KUNIT_EXPECT_EQ(test, -ENODEV,
+			dispatch_hid_bpf_output_report(hdev, buf, sizeof(buf), 0, false));
+	KUNIT_EXPECT_PTR_EQ(test, ERR_PTR(-ENODEV),
+			    dispatch_hid_bpf_device_event(hdev, HID_INPUT_REPORT, buf,
+							  &buf_size, &size, 0, 0, false));
+}
+
 /* like init_srcu_struct() failing, which leaves the SRCU unusable */
 static int hid_bpf_test_device_init_fails(struct hid_device *hdev)
 {
@@ -147,6 +189,7 @@ static void hid_bpf_test_alloc_failure(struct kunit *test)
 static struct kunit_case hid_bpf_test_cases[] = {
 	KUNIT_CASE(hid_bpf_test_device),
 	KUNIT_CASE(hid_bpf_test_alloc_failure),
+	KUNIT_CASE(hid_bpf_test_dispatch_after_destroy),
 	{}
 };
 

-- 
2.56.1

