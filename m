Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796246611;
	b=MSVFX9qalBu1/blVAmWVnTCoXjItZk3vudnxIdK9d/CLhGAj3o/kChkLW7ZR5lSdBUV/
	 APVH8NdGPw/3kKkbXQzvTsFXAbsryPxGXGakCqZD3WvZvfS8qdGy5Yc9C2XjVPZcbF4dt
	 ula2d1KbUNz8FPE2HCb+VDLF/38zCrsqd97O+8vn/xI68yAVfz8+QXhRGXTNRBG8m7+16
	 ocUWiINzszg72lv8xs0b1yy+dGl9hg2F5VOVX/tSYUgwsVnhDLEGHxCQtHREJk4EfBMLp
	 uknApJnzGcbes9Aiu62OyQVKLJ8o7LVYv1299bgld0I5BHqWX9qSzY4zMKqxIwju3Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246611;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qATHuB8ZEPGyG9HQOjcXWfhtNTi3Iqx86N3B73WRN/E=;
	b=RS1Y7O8bosqQzyPaicVeowhZndqih+UAOAqU/YodYH1rDoaxibgvFg27/PtByKm1DKVa
	 kZxFiZc+9M/Y+OTWesT6o0jcjMRxojT/aIO+haHTVGEufPcC4HZV/zIm4dretwyGeGJtY
	 LfDGRaY/IAEfgjTJKafX+Q19thTP1DX5eP0RFFz1MW8mbZp48NLzWrgfHRjxIEG4RNDSO
	 srYIFeedHVwy895my3w/dR2zZXnJLmXKfNXJNdezXhi5BQ8RCB7kk8rNQ/mN+e2m+3xM0
	 t/gzO5hHgf+tKaJFCvqzmwMm5ZAJE4qVecvvJYrJ6CgWpV2n7JSXsxtXvJTeRwhblZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pyej51eS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C63606A336;
	Wed,  2 Dec 2026 21:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pyej51eS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796246611;
	b=c+rw3WYAbyGkCCF8d0njik7wXriYunfFrQoPZWylAXP95pxxkOqELFUirbenYvX+PYsH
	 hA4F+MgUnLxrmPHkZGoAMjplLF3WA6N/tGFxx5fp6zPVk9ZoWQNGbilJhvdJD9akh3BUE
	 pK4hlNapVjFdqdSP53AmKSdG0XX/hH6i32kSauZDPkLctGDmVKa/aDM+knM0cJUcpYSG0
	 1bLQ+xT8ua20sc6o5Daccewv9WGzkcXvllV1vwiPThruFPPP1aQIc5t3i16y/A/T14Bml
	 m/c5U2xO2u3uNCMKz+XLf5+BIDqolGlP85o9GgMf9VC5K4ZnCytRIbuf/D3ge0lckTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796246611;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qATHuB8ZEPGyG9HQOjcXWfhtNTi3Iqx86N3B73WRN/E=;
	b=1w6w6iPaJdOIxEEEoxaDGvGKPW+vyj/PBL0vHeYlia2LDc7mD58h2dSE5DyE29JrXGRm
	 WyXAuU6y+d6+MoWUhgmPxx3yxCaYPPv1mckUYmLkI/I+T0u8S0DV8NHvz1FbA/6xYnEdF
	 uJRIpWo6FpZt1dJypID/nBrJm2srrdb975efx5wV2CPOhJSJlM+ps9l3xgm8yytuuJlVw
	 b+KsiHHu/wVutQcFawadOQbIkBNgH6Q+ReLrhYyoIeWLP6faVHan+BMjoByLJxaYGuIgM
	 t3c3M42aeGExytsIItR5BMo4IMAWWmAZfLKCrIFVYFdaRYXduGlFeynTV9WJHx7l11w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 309B31F008A0;
	Wed,  2 Dec 2026 21:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246611;
	bh=qATHuB8ZEPGyG9HQOjcXWfhtNTi3Iqx86N3B73WRN/E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pyej51eSVhNfFeO2KfUiVGXz+n4+z2iKYKAxH12djn21I8fw/wcYJC34bA6HXUMZB
	 OdAp2e+w6zMmP/omFKo9GHqSOpED9YNlzMTUb8bcK/m9XKpeH916Voa6RPx4SkJ2yQ
	 6gkH51NI77Cq9cTe2asF7vAyd6FhVTk7Jhw+r9tEwSmd8O6GitP5i4l3G1yozxJdVj
	 onhYk3kr8aJ/PBcACBdIgUyK90su3NzoTG3IDcrIw2J3WblpGiW86pqb03dsw6Zx/A
	 79o32fHYhDZNgV+kDGr9lPtGiL8xiEw4I+jDsUybP1nTfL87rwxiwlhkUP1zn7Hb4v
	 XsCLdz7Af4PaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AFB2E4F67D;
	Wed,  2 Dec 2026 21:23:19 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Wed, 02 Dec 2026 22:22:29 +0100
Subject: [PATCH 2/4] selftests/hid: test a device event on a refused report
 descriptor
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
Message-Id: <20261202-hid-bpf-event-buffer-v1-2-53e3b6ce8336@proton.me>
References: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
In-Reply-To: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796246553; l=6010;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=kL0yWKdHtO4yS8L3SigA70wxaRbvDc1YDsw1CgL8yP0=;
 b=b8DcQvurwdrevLwJJU8unJWQH6lAxXWVbojAw4kHItjDFIa9a4qyzqOwoyWH6Ykx+mbVKSm97
 3+ZFIHSo4aoAVwF9Q9KyeXHhnN6Nie5t8dK5zrgUQqNpeyExmWAW4T4
X-Developer-Key: i=yassine.ouamer@proton.me; a=ed25519;
 pk=gkJ91ZESe2vybH06g6rhwkRKLj/Uh2p1mvCXczI4azU=
X-Endpoint-Received: by B4 Relay for yassine.ouamer@proton.me/20261202 with
 auth_id=1727
X-Original-From: Yassine Ouamer <yassine.ouamer@proton.me>
Reply-To: yassine.ouamer@proton.me
Content-Transfer-Encoding: 7bit

From: Yassine Ouamer <yassine.ouamer@proton.me>

Create a uhid device whose report descriptor the HID core refuses,
attach a struct_ops with both a report descriptor fixup that makes it
valid and a hid_device_event hook, then inject one event: the program
must see it and be able to change it. Without "HID: bpf: don't
allocate an empty device event buffer", this oopses in
dispatch_hid_bpf_device_event().

The device only starts once the fixup is attached, so the uhid events
are listened to after the programs are loaded.

The bug was found while writing a HID-BPF program for that device; the
analysis, this change and its commit message were written with an AI
coding assistant (Claude, by Anthropic).

Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
 tools/testing/selftests/hid/hid_bpf.c   | 73 +++++++++++++++++++++++++++++++++
 tools/testing/selftests/hid/progs/hid.c | 53 ++++++++++++++++++++++++
 2 files changed, 126 insertions(+)

diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selftests/hid/hid_bpf.c
index 8c41ebfb85e4..568d84e0eeaa 100644
--- a/tools/testing/selftests/hid/hid_bpf.c
+++ b/tools/testing/selftests/hid/hid_bpf.c
@@ -1010,6 +1010,79 @@ TEST_F(hid_bpf, test_rdesc_fixup_change_uniq_name_phys)
 
 }
 
+/*
+ * A report descriptor the kernel refuses: a report size over 256 bits
+ */
+static __u8 refused_rdesc[] = {
+	0x06, 0x00, 0xff,	/* Usage Page (Vendor Defined Page 1) */
+	0x09, 0x01,		/* Usage (Vendor Usage 1) */
+	0xa1, 0x01,		/* COLLECTION (Application) */
+	0x85, 0x01,			/* REPORT_ID (1) */
+	0x09, 0x01,			/* Usage (Vendor Usage 1) */
+	0x15, 0x00,			/* LOGICAL_MINIMUM (0) */
+	0x26, 0xff, 0x00,		/* LOGICAL_MAXIMUM (255) */
+	0x95, 0x01,			/* REPORT_COUNT (1) */
+	0x76, 0x00, 0x04,		/* REPORT_SIZE (1024) */
+	0x81, 0x02,			/* INPUT (Data,Var,Abs) */
+	0xc0,			/* END_COLLECTION */
+};
+
+/*
+ * A device whose own report descriptor the kernel refuses has no reports
+ * until a HID-BPF program fixes it. Attach one that fixes it and also
+ * has a hid_device_event hook, then inject an event: the program must see
+ * it and be able to change it.
+ */
+TEST_F(hid_bpf, test_rdesc_fixup_refused_device_event)
+{
+	const struct test_program progs[] = {
+		{ .name = "hid_rdesc_fixup_refused" },
+	};
+	__u8 buf[MAX_BUF_SIZE] = {0};
+	void *uhid_err;
+	int err;
+
+	if (variant->rdesc != rdesc)
+		SKIP(return, "not compatible report descriptor");
+
+	/*
+	 * The fixture's device replaced with one the kernel refuses. It starts
+	 * only once the program fixed its descriptor, so the uhid events are
+	 * listened to after that.
+	 */
+	uhid_destroy(_metadata, &self->hid);
+	pthread_join(self->hid.tid, &uhid_err);
+	close(self->hid.uhid_fd);
+	self->hid.pid = 0x0a37;
+	self->hid.uhid_fd = open("/dev/uhid", O_RDWR | O_CLOEXEC);
+	ASSERT_GE(self->hid.uhid_fd, 0) TH_LOG("open uhid-cdev failed");
+	err = uhid_create(_metadata, self->hid.uhid_fd, self->hid.dev_id, self->hid.bus,
+			  self->hid.vid, self->hid.pid, refused_rdesc, sizeof(refused_rdesc));
+	ASSERT_OK(err) TH_LOG("create uhid device failed");
+	self->hid.hid_id = get_hid_id(&self->hid);
+	ASSERT_GT(self->hid.hid_id, 0) TH_LOG("Could not locate uhid device id");
+
+	LOAD_PROGRAMS(progs);
+
+	err = uhid_start_listener(_metadata, &self->hid.tid, self->hid.uhid_fd);
+	ASSERT_OK(err) TH_LOG("could not start udev listener");
+
+	/* inject one event */
+	buf[0] = 1;
+	buf[1] = 42;
+	uhid_send_event(_metadata, &self->hid, buf, 9);
+
+	/* check that hid_refused_event() was executed */
+	ASSERT_EQ(self->skel->data->callback_check, 42) TH_LOG("callback_check1");
+
+	/* read the data from hidraw */
+	memset(buf, 0, sizeof(buf));
+	err = read(self->hidraw_fd, buf, sizeof(buf));
+	ASSERT_EQ(err, 9) TH_LOG("read_hidraw");
+	ASSERT_EQ(buf[0], 1);
+	ASSERT_EQ(buf[2], 47);
+}
+
 static int libbpf_print_fn(enum libbpf_print_level level,
 			   const char *format, va_list args)
 {
diff --git a/tools/testing/selftests/hid/progs/hid.c b/tools/testing/selftests/hid/progs/hid.c
index 48aa8088cc53..88aa122f4d94 100644
--- a/tools/testing/selftests/hid/progs/hid.c
+++ b/tools/testing/selftests/hid/progs/hid.c
@@ -639,3 +639,56 @@ SEC(".struct_ops.link")
 struct hid_bpf_ops test_infinite_loop_input_report = {
 	.hid_device_event = (void *)hid_test_infinite_loop_input_report,
 };
+
+/*
+ * A report descriptor for a device whose own one the kernel refuses: one
+ * input report, ID 1, of 8 bytes
+ */
+static const __u8 fixed_refused_rdesc[] = {
+	0x06, 0x00, 0xff,	/* Usage Page (Vendor Defined Page 1) */
+	0x09, 0x01,		/* Usage (Vendor Usage 1) */
+	0xa1, 0x01,		/* COLLECTION (Application) */
+	0x85, 0x01,			/* REPORT_ID (1) */
+	0x19, 0x01,			/* USAGE_MINIMUM (1) */
+	0x29, 0x08,			/* USAGE_MAXIMUM (8) */
+	0x15, 0x00,			/* LOGICAL_MINIMUM (0) */
+	0x26, 0xff, 0x00,		/* LOGICAL_MAXIMUM (255) */
+	0x95, 0x08,			/* REPORT_COUNT (8) */
+	0x75, 0x08,			/* REPORT_SIZE (8) */
+	0x81, 0x02,			/* INPUT (Data,Var,Abs) */
+	0xc0,			/* END_COLLECTION */
+};
+
+SEC("?struct_ops.s/hid_rdesc_fixup")
+int BPF_PROG(hid_rdesc_fixup_refused, struct hid_bpf_ctx *hid_ctx)
+{
+	__u8 *data = hid_bpf_get_data(hid_ctx, 0 /* offset */, 4096 /* size */);
+
+	if (!data)
+		return 0; /* EPERM check */
+
+	__builtin_memcpy(data, fixed_refused_rdesc, sizeof(fixed_refused_rdesc));
+
+	return sizeof(fixed_refused_rdesc);
+}
+
+SEC("?struct_ops/hid_device_event")
+int BPF_PROG(hid_refused_event, struct hid_bpf_ctx *hid_ctx, enum hid_report_type type)
+{
+	__u8 *rw_data = hid_bpf_get_data(hid_ctx, 0 /* offset */, 3 /* size */);
+
+	if (!rw_data)
+		return 0; /* EPERM check */
+
+	callback_check = rw_data[1];
+
+	rw_data[2] = rw_data[1] + 5;
+
+	return hid_ctx->size;
+}
+
+SEC(".struct_ops.link")
+struct hid_bpf_ops rdesc_fixup_refused = {
+	.hid_rdesc_fixup = (void *)hid_rdesc_fixup_refused,
+	.hid_device_event = (void *)hid_refused_event,
+};

-- 
2.53.0


