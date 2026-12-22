Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968189;
	b=wOOIepf+FMJ0qmEzo61Icq7SOwuFqpSg4fcOLrFARQjwOlMHTNmlJLw9JWePcCs4GMi7
	 aPUNWw840r0oyguT5yctm8uQOL4lp6LlilWnkUZG728FxXY5Q8HqA6ZgLoCWNZYNHj4I/
	 6MZ68pTO/18bOdaQROqLIJ8zuHBb9SFxU9/Qx0QAp+o06UyU6dwFr9fmAM427qFQIQkoa
	 dTmhRQsjxqr0wZ5pdH2sFgesIUyEuli62hUMvPWTQ9X+4pv42ia0fqly6PlSUySwX6dV6
	 N0Kc/jl766r/ACmAqLOxnMkrpxNlX2WD3zq/RHFy2bXmDLLRR4fEGqno1NIiWwRw1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968189;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x17k17ymArcz8poVMwSUsbKks3VeYmJH40HYn+sop/s=;
	b=YNHvf36upI/ODwyDIl21+BMHFaVmS+fUfiv2/4R2ixOe+MzJ1D3bTPGSVhoGB4iUlvRE
	 /G9mzmHZ7TbCDYVLp0bbTdZc9W4Ok9FQU9j4Q4pHYXxutpHSQngwfkGY/d9/AxPrm05DB
	 Jl8zY4nBXQIjU1c3o48ylpgY6v8oPDP8LD2DrjknJS1BiIbo55s5lDHtLn+DGp/c13b7h
	 m7AIfD+0h2SJbQm8G9FqViZz/2Nth17KFGxYcosNMdQF3UXSISaRvsgdGwd1v5m0GsZVO
	 qgCp2udyLlSYSRMvyOBCI4nuhH1s/leuUNB0/xhLgnFaxx043jEjoA8PmiqH04Yzwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hi/Te+JJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC76606A333;
	Tue, 22 Dec 2026 19:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hi/Te+JJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102AC1F000D9;
	Tue, 22 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968189;
	bh=x17k17ymArcz8poVMwSUsbKks3VeYmJH40HYn+sop/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Hi/Te+JJV6UaZ3BhlHJ2mt0XtvJNjHNBjm4UdOlzDr4YUCKChPhIeHoll4IkV4h1g
	 M6J5Qyf81+dB/opsn4xHEfZ+fGcs8xOWr1ZLRSxtf2w+it6BpvNx8w2eXx4g4xogIX
	 152xrBhHe1Yw6Xo7+Akc7RckUx1Vomn4iOjw/RuGL776RecVD79J+Pl9Zhn8UTQKA2
	 Sj6qMC1VN1aRkLK3Yw+9aEEV5sWgAPWKTe6gQmnuVtviBx0SOMRFljIBXMBRA+hnib
	 s0porQU8rAlobzPWy1tP0YC0a3J1KTMhluhHHUHQjMy3fYaz+0i2ACPfxrfITLbwP1
	 2ppaREL4rzloA==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:35:52 +0100
Subject: [PATCH 01/20] HID: bpf: add KUnit tests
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-1-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=8537;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=Tc5lXjYVQWDi3+MB3ZdFLEE3+PiV+ZUflXUl6xCCHOQ=;
 b=s/D7QjSmNzv8ul/s/XNPINXbhG4aXbqphEGidC/RKjLWz7KeB0OvxMsmh/lCUdOryV2iZgFKh
 9SfME0NYGTZD8qWCvkheL1hgUrh5e6jFEZe0z8A7PM5p9XQZWCYT9gF
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Add a KUnit suite for HID-BPF, run with:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
                                     --kunitconfig=drivers/hid/bpf

The tests call the struct_ops callbacks and the kfuncs directly from C,
on a fake HID device registered through a minimal hid_ll_driver: no BPF
program is involved. This lets later tests set up orderings a BPF
program can't, like holding a HID-BPF context across the device removal.

The file is included at the end of hid_bpf_struct_ops.c to reach the
static struct_ops callbacks, and the kfunc prototypes move to
hid_bpf_dispatch.h for the tests to call them.

The first test checks the fake device: it is bound to hid-generic, found
by its id like a struct_ops would find it, and a HID-BPF context gets a
GET_REPORT answered by the fake transport.

UML can't build HID_BPF, which needs BPF_JIT and
DYNAMIC_FTRACE_WITH_DIRECT_CALLS, hence the x86_64 run. CONFIG_HIDRAW is
needed for hid-generic to bind the vendor defined test device. KASAN,
lockdep and RCU list checking are enabled, as the tests are mostly about
the device lifetime and its locking.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/.kunitconfig         |  17 +++++
 drivers/hid/bpf/Kconfig              |  12 +++
 drivers/hid/bpf/hid_bpf_dispatch.h   |   6 ++
 drivers/hid/bpf/hid_bpf_kunit.c      | 138 +++++++++++++++++++++++++++++++++++
 drivers/hid/bpf/hid_bpf_struct_ops.c |   4 +
 5 files changed, 177 insertions(+)

diff --git a/drivers/hid/bpf/.kunitconfig b/drivers/hid/bpf/.kunitconfig
new file mode 100644
index 000000000000..3c8648dbe610
--- /dev/null
+++ b/drivers/hid/bpf/.kunitconfig
@@ -0,0 +1,17 @@
+CONFIG_KUNIT=y
+CONFIG_HID=y
+CONFIG_HIDRAW=y
+CONFIG_BPF=y
+CONFIG_BPF_SYSCALL=y
+CONFIG_BPF_JIT=y
+CONFIG_FTRACE=y
+CONFIG_FUNCTION_TRACER=y
+CONFIG_DYNAMIC_FTRACE=y
+CONFIG_HID_BPF=y
+CONFIG_HID_BPF_KUNIT_TEST=y
+CONFIG_KASAN=y
+CONFIG_KASAN_GENERIC=y
+CONFIG_DEBUG_KERNEL=y
+CONFIG_PROVE_LOCKING=y
+CONFIG_RCU_EXPERT=y
+CONFIG_PROVE_RCU_LIST=y
diff --git a/drivers/hid/bpf/Kconfig b/drivers/hid/bpf/Kconfig
index d65482e02a6c..d4d9cc4bd904 100644
--- a/drivers/hid/bpf/Kconfig
+++ b/drivers/hid/bpf/Kconfig
@@ -13,4 +13,16 @@ config HID_BPF
 
 	For documentation, see Documentation/hid/hid-bpf.rst
 
+config HID_BPF_KUNIT_TEST
+	bool "KUnit tests for HID-BPF" if !KUNIT_ALL_TESTS
+	depends on HID_BPF && HID=y && KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  KUnit tests for HID-BPF, calling the struct_ops and kfuncs from C
+	  on a fake HID device. HID-BPF needs the BPF JIT and ftrace, which
+	  UML doesn't have: run them on another architecture, for instance
+	  with "kunit.py run --arch=x86_64 --kunitconfig=drivers/hid/bpf".
+
+	  If unsure, say N.
+
 endmenu
diff --git a/drivers/hid/bpf/hid_bpf_dispatch.h b/drivers/hid/bpf/hid_bpf_dispatch.h
index 44c6ea22233f..d7c43dc5f556 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.h
+++ b/drivers/hid/bpf/hid_bpf_dispatch.h
@@ -17,6 +17,12 @@ int hid_bpf_allocate_event_data(struct hid_device *hdev);
 void __hid_bpf_ops_destroy_device(struct hid_device *hdev);
 int hid_bpf_reconnect(struct hid_device *hdev);
 
+/* kfuncs, also called from the KUnit tests */
+struct hid_bpf_ctx *hid_bpf_allocate_context(unsigned int hid_id);
+void hid_bpf_release_context(struct hid_bpf_ctx *ctx);
+int hid_bpf_hw_request(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz,
+		       enum hid_report_type rtype, enum hid_class_request reqtype);
+
 struct bpf_prog;
 
 #endif
diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
new file mode 100644
index 000000000000..e4b7e61c77b0
--- /dev/null
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * KUnit tests for HID-BPF
+ *
+ * Included at the end of hid_bpf_struct_ops.c, to reach hid_bpf_reg().
+ *
+ * The struct_ops and kfuncs are called directly, with a struct hid_bpf_ops
+ * filled from C: no BPF program is involved.
+ */
+
+#include <kunit/test.h>
+
+/* a vendor defined device with a single 1-byte feature report, ID 1 */
+static const u8 hid_bpf_test_rdesc[] = {
+	0x06, 0x00, 0xff,	/* Usage Page (Vendor Defined Page 1) */
+	0x09, 0x01,		/* Usage (Vendor Usage 1) */
+	0xa1, 0x01,		/* Collection (Application) */
+	0x85, 0x01,		/*  Report ID (1) */
+	0x09, 0x01,		/*  Usage (Vendor Usage 1) */
+	0x15, 0x00,		/*  Logical Minimum (0) */
+	0x26, 0xff, 0x00,	/*  Logical Maximum (255) */
+	0x75, 0x08,		/*  Report Size (8) */
+	0x95, 0x01,		/*  Report Count (1) */
+	0xb1, 0x02,		/*  Feature (Data,Var,Abs) */
+	0xc0,			/* End Collection */
+};
+
+static int hid_bpf_test_parse(struct hid_device *hdev)
+{
+	return hid_parse_report(hdev, hid_bpf_test_rdesc, sizeof(hid_bpf_test_rdesc));
+}
+
+static int hid_bpf_test_start(struct hid_device *hdev)
+{
+	return 0;
+}
+
+static void hid_bpf_test_stop(struct hid_device *hdev)
+{
+}
+
+static int hid_bpf_test_open(struct hid_device *hdev)
+{
+	return 0;
+}
+
+static void hid_bpf_test_close(struct hid_device *hdev)
+{
+}
+
+#define HID_BPF_TEST_FEATURE_VALUE 0x42
+
+/* answers GET_REPORT of feature 1 with HID_BPF_TEST_FEATURE_VALUE */
+static int hid_bpf_test_raw_request(struct hid_device *hdev, unsigned char reportnum,
+				    __u8 *buf, size_t len, unsigned char rtype,
+				    int reqtype)
+{
+	if (reportnum != 1 || rtype != HID_FEATURE_REPORT ||
+	    reqtype != HID_REQ_GET_REPORT || len < 2)
+		return -EIO;
+
+	buf[1] = HID_BPF_TEST_FEATURE_VALUE;
+	return 2;
+}
+
+static const struct hid_ll_driver hid_bpf_test_ll_driver = {
+	.parse = hid_bpf_test_parse,
+	.start = hid_bpf_test_start,
+	.stop = hid_bpf_test_stop,
+	.open = hid_bpf_test_open,
+	.close = hid_bpf_test_close,
+	.raw_request = hid_bpf_test_raw_request,
+};
+
+KUNIT_DEFINE_ACTION_WRAPPER(hid_bpf_test_destroy_device, hid_destroy_device,
+			    struct hid_device *);
+KUNIT_DEFINE_ACTION_WRAPPER(hid_bpf_test_release_context, hid_bpf_release_context,
+			    struct hid_bpf_ctx *);
+
+/* create and add a device, destroyed at the end of the test */
+static struct hid_device *hid_bpf_test_create_device(struct kunit *test)
+{
+	struct hid_device *hdev;
+
+	hdev = hid_allocate_device();
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, hdev);
+
+	/* hid_destroy_device() also frees a device that was never added */
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, hid_bpf_test_destroy_device, hdev));
+
+	hdev->ll_driver = &hid_bpf_test_ll_driver;
+	hdev->bus = BUS_VIRTUAL;
+	hdev->vendor = 0x0001;
+	hdev->product = 0x0a37;
+	strscpy(hdev->name, "hid-bpf-kunit", sizeof(hdev->name));
+
+	KUNIT_ASSERT_EQ(test, 0, hid_add_device(hdev));
+	/* bound to hid-generic, the reports are parsed */
+	KUNIT_ASSERT_NOT_NULL(test, hdev->driver);
+
+	return hdev;
+}
+
+/* the device is added, found by HID-BPF, and reachable through a context */
+static void hid_bpf_test_device(struct kunit *test)
+{
+	struct hid_device *hdev, *found;
+	struct hid_bpf_ctx *ctx;
+	u8 buf[2] = { 1 }; /* report ID */
+
+	hdev = hid_bpf_test_create_device(test);
+
+	found = hid_get_device(hdev->id);
+	KUNIT_ASSERT_PTR_EQ(test, found, hdev);
+	hid_put_device(found);
+
+	ctx = hid_bpf_allocate_context(hdev->id);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, hid_bpf_test_release_context, ctx));
+	KUNIT_EXPECT_PTR_EQ(test, ctx->hid, hdev);
+
+	KUNIT_EXPECT_EQ(test, 2, hid_bpf_hw_request(ctx, buf, sizeof(buf), HID_FEATURE_REPORT,
+						    HID_REQ_GET_REPORT));
+	KUNIT_EXPECT_EQ(test, buf[1], HID_BPF_TEST_FEATURE_VALUE);
+}
+
+static struct kunit_case hid_bpf_test_cases[] = {
+	KUNIT_CASE(hid_bpf_test_device),
+	{}
+};
+
+static struct kunit_suite hid_bpf_test_suite = {
+	.name = "hid-bpf",
+	.test_cases = hid_bpf_test_cases,
+};
+kunit_test_suite(hid_bpf_test_suite);
diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
index c90b68956cb3..cdfbe8027bcb 100644
--- a/drivers/hid/bpf/hid_bpf_struct_ops.c
+++ b/drivers/hid/bpf/hid_bpf_struct_ops.c
@@ -339,3 +339,7 @@ static int __init hid_bpf_struct_ops_init(void)
 	return register_bpf_struct_ops(&bpf_hid_bpf_ops, hid_bpf_ops);
 }
 late_initcall(hid_bpf_struct_ops_init);
+
+#if IS_ENABLED(CONFIG_HID_BPF_KUNIT_TEST)
+#include "hid_bpf_kunit.c"
+#endif

-- 
2.56.1

