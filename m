Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968192;
	b=C29+tvwX6uTP021hwr4BYzx2NojsXOAB1hV4tQgsm8897osmrDq8KYw7xPl7LM+nlC5h
	 nKbTdKOxHgHIS1kf56/cadMRhm2VxWIl2ki6miL4STg4wz4MIdSwua/XkgTZBhx+8lQLU
	 N+VuniBuCK5TRbkcpWi5amh0l279tTYPI1gBYx3nkknDEO+oJXNtFebkx59HCL/TMWaAX
	 YWKVeS9+tJeg1d/7Y56NOhR02fSVJfcMwtRIx7YwyqiS2dQkrGUNzeHs7pBol5B9d51eD
	 3HWa0gofEPlDQ7zG9LUxXKvhKmv6QaZDGx9Ei5SS/UdmA2ZLcHMh2grkaM/R6FIHy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968192;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lDqs8QS+pVPZ1KKbqVEnVpAQNkziRkTy1/mPXYAv6mk=;
	b=dNQDM4n7hTBpd18TzhphN2KIbfiNtS2eQIfQeTkWDiZJgy0xH8Lv/rnFNHhyNWCB32yS
	 S9m4GdiYH3uqachJOoSdHT3rIJe9DI0DFbP6PC/3emhEujc8iVCLYM158RWfq6xtHfigQ
	 C3uV6c7AR+VPpPqOmIEWfAomSAscx8Stf/K9p1hyOWSwAWrxTTDwWm00VU+Lnv3MbBBrg
	 ECqJpg30mTpdcxnbRB7jZ0A3KfYOIfj6+9oEcmXxYkeVJhPgCy1TEsGVVlW2XD6Er5qZM
	 tsk9y8fYpWH4ANMlimguEpR/dAGknM45h7re0g4YLbTFGlGvxOtTU3VR07wyM5HQZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McYQ+o3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FF2606A681;
	Tue, 22 Dec 2026 19:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McYQ+o3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D8D1F000DA;
	Tue, 22 Dec 2026 19:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968192;
	bh=lDqs8QS+pVPZ1KKbqVEnVpAQNkziRkTy1/mPXYAv6mk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=McYQ+o3QgU2TnKPuD6GdnNUz6H8zgvVUI1ozA9Luz0kYwSlZYkv+kPR4Fj7QJaZRg
	 xHgRG8YSTl4HV6/XCQoaJMKQ/5bV02NjyW9+xYDTDtKWHDLnQXKOsjdmb7N3Zf+xmE
	 G1E1YW27BZ2UOHtwKuEgVf6XQQQqqk7tsVKQRGuM1hA0KjhwkatuPz2FzWmXicAzPW
	 5cSPsWJGJW+rImNZv7wZOJeZfoM+FNg6xagAAPjV5ExsjOsAlkar7ONeNIQ3wyRPK/
	 erXcgbgNPgcDKTZtypGsubrGXPXo4C0QGvAJZb0cyIL3QvU1Hza2guZxQVL+UFpXxz
	 /O9JZr/rB0iww==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:53 +0100
Subject: [PATCH 02/20] HID: bpf: test hid_allocate_device() failing to set
 up HID-BPF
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-2-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=2553;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=LDBio26gKQ/3bwbUhGXy9h0fWzHWyjP5ELykLd4+8Ms=;
 b=olReR+2XT62XPr4tfQtuDyuaNYY+6fzIx3CU/bpuTUSjM8Z+xxJ9RHH0Zs08QRkQrBEcFeKM6
 X+KCs86LprOBPDw0s86LEvkKX95Q6d4fGaib+tsg9oadZPGAI2MTyEA
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Commit 98c421f10f24 ("HID: core: fix device cleanup on allocation
failure") made hid_allocate_device() stop calling hid_destroy_device()
when hid_bpf_device_init() fails: the SRCU struct is not usable after
init_srcu_struct() failed, and cleaning it up crashes.

Add a KUnit test making hid_bpf_device_init() fail through a static
stub, so this stays fixed when the SRCU lifetime changes.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c |  3 +++
 drivers/hid/bpf/hid_bpf_kunit.c    | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index d058403bcd4f..c92f768b6298 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -7,6 +7,7 @@
  */
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <kunit/static_stub.h>
 #include <linux/bitops.h>
 #include <linux/btf.h>
 #include <linux/btf_ids.h>
@@ -663,6 +664,8 @@ EXPORT_SYMBOL_GPL(hid_bpf_destroy_device);
 
 int hid_bpf_device_init(struct hid_device *hdev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(hid_bpf_device_init, hdev);
+
 	INIT_LIST_HEAD(&hdev->bpf.prog_list);
 	mutex_init(&hdev->bpf.prog_list_lock);
 	return init_srcu_struct(&hdev->bpf.srcu);
diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index e4b7e61c77b0..f5f11b6fe038 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -8,6 +8,7 @@
  * filled from C: no BPF program is involved.
  */
 
+#include <kunit/static_stub.h>
 #include <kunit/test.h>
 
 /* a vendor defined device with a single 1-byte feature report, ID 1 */
@@ -126,8 +127,26 @@ static void hid_bpf_test_device(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, buf[1], HID_BPF_TEST_FEATURE_VALUE);
 }
 
+/* like init_srcu_struct() failing, which leaves the SRCU unusable */
+static int hid_bpf_test_device_init_fails(struct hid_device *hdev)
+{
+	return -ENOMEM;
+}
+
+/* hid_allocate_device() fails when hid_bpf_device_init() fails */
+static void hid_bpf_test_alloc_failure(struct kunit *test)
+{
+	struct hid_device *hdev;
+
+	kunit_activate_static_stub(test, hid_bpf_device_init, hid_bpf_test_device_init_fails);
+
+	hdev = hid_allocate_device();
+	KUNIT_EXPECT_EQ(test, PTR_ERR_OR_ZERO(hdev), -ENOMEM);
+}
+
 static struct kunit_case hid_bpf_test_cases[] = {
 	KUNIT_CASE(hid_bpf_test_device),
+	KUNIT_CASE(hid_bpf_test_alloc_failure),
 	{}
 };
 

-- 
2.56.1

