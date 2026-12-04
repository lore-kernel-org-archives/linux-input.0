Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416668;
	b=EZN/sFaYdwZuhhZHaOfFpP33V6ssbDSSRq7g//GsnXcEZcBytzZ6lL35um9+KEC/EWb7
	 cnbySwHCT9Jiggza/yquR+I/gj9oIorn44SOwf1dVcctfvGzrKXWv9GaxbOobUYXEBF/2
	 EQmOf+zw3q73LF6bgTDIqHUcBgynkUiMJ00qSdxN2aQSowI9j98LJVlkkMrd+4WiIj7Yj
	 5DCEYv0Obejk+wy8vqdePgE4vtRn4DEpPaN7YTrynDkh3+dXtlwUbsDuGM/WLzP+XCaAO
	 RzxH9Ub6Mf+nTWknzVG6Duvic+Nc+pW46CPAu/30SUCYJ074Ns4eL/2kpjum/W2SUxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qATHuB8ZEPGyG9HQOjcXWfhtNTi3Iqx86N3B73WRN/E=;
	b=T9ZoQXlCYuoPGq6FqBZmB2z1EO9utG9+lb4bJiJgf+CG5f6Q6MhZGrEshm0nq9Ihnr5b
	 RE3tIHEB7vjiVCqBdYRis6mEj0CfwKIkLmSrqlapOxcMwgJ5zDm6Q3yWQ0on0NWaRVEp9
	 a05NWsXrh3l6i26fM9kfpmBfWkfit0Cj1webMLRQ6bxs6Ids/Kky1UPQLMCCxJaoJYNLb
	 WZdiJCbdLN3N6IFM2UZXxREAd8tg8eWw9KQLGgrq/MQ4YJurT3/gRLFGKvIF7Zw5kaVVc
	 5B2i46A4hFL43+QB3OOg47VVMyd17d6A9/jAbqLmZ4lkQ9OrdOACD69qadqgTr5RomA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGR6EmC6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5917F606A334;
	Fri,  4 Dec 2026 20:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGR6EmC6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796416668;
	b=tPch7Ycv2QAV5sHaQDKuu2FO7FNqqeezHoOziwY28CAO+WrOzoDyfY+Y/aTLUvgMc8fN
	 70ZUVKq3W7hi9mSZkWe6JIzwRPpTcgkCHQ8jkdf2Pfh9/lpJ5y66ce69gHYprsYEogvPV
	 t7VwedkKYfwQyusf0ipOAJobbbHnFpteknJCrrRJPwANx2q4NV75RomQN6ZAw5kzllsly
	 vj2pPIvC4ecDgx04GyEkt/QsZgM/Q0ySgRLW6TVujFEGaiM4tN1VKzNuC45YM6KIC5sen
	 pGObdkyefxp6P8ayhQOASjgYSUiU7wARBLsEssYotKJMXfWW/EunzVh0WGNuEejW/cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796416668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qATHuB8ZEPGyG9HQOjcXWfhtNTi3Iqx86N3B73WRN/E=;
	b=EG8vwZfegM3p1xs/cEqYMAUPczJPdN1Npx0kKyco2AqHchZ0SXFTdonluyFDEbmw2TnW
	 MXqvi70JvE+WiCg4vK0RtcJstWJpG/upNgt4bmvtaVsypsr6SUKHVS+7i4l54gUNsa/Ng
	 bFAK+brbZN4HwZ5jreWPs5N8XgYlqFxg8EE0uNXMHRY4+7v4ZuXiTRPQGk9tLUF4Xwbf8
	 MUH6Vl1qhB+mg+Gtlj9C3mY5sCXoHMYUWvFn+2mdftdjEWSQbZxnwLt8WE1ZqFSZ1fJyk
	 yISwjWoctEOHt+V/3ITXUi3Nmch8ESXXxhNXAa7hU/9low7pMcktYqHZcPzoy4OMU7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E9441F00936;
	Fri,  4 Dec 2026 20:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416668;
	bh=qATHuB8ZEPGyG9HQOjcXWfhtNTi3Iqx86N3B73WRN/E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EGR6EmC6uXB8cJ7YawN+Cn4+vaNnmli4LCGQtc9DOiqvyJHTckCfuCyU/91dEVkOG
	 HLke0pzdD76Vzkj+amtgrVsd1rD2UdUAkq2YCBTlshUl9dTytLYm71WmiVqgEn13dd
	 lKdppFeQ70v21Fp0H/Exe4Bp3DQZhXg9aZT1v4syANbx+r8L7w3E6HA1f3bkGBi2wp
	 Cbh4TTc7QH0DBW1WmaAP9WvFJN219KrhuLHdpSAI+GjOc52ZFKQnYtPEHS3Fv+HGLU
	 iC7kRArlxmhktm+y35PHVkz8d57z7SIHqu5Zj8Ux1rrrL4K9ujEwcw/MBhYMHYAr4v
	 yd8Ue791ALnqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C76C85003A;
	Fri,  4 Dec 2026 20:37:46 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 21:36:56 +0100
Subject: [PATCH v2 2/4] selftests/hid: test a device event on a refused
 report descriptor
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
Message-Id: <20261204-hid-bpf-event-buffer-v2-2-188e8e960231@proton.me>
References: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
In-Reply-To: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796416619; l=6010;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=kL0yWKdHtO4yS8L3SigA70wxaRbvDc1YDsw1CgL8yP0=;
 b=9d1XdYZXYQJqlIohh5tZ0RJnqsOb7S7xLMIVvdFPIpaInowX3JAumN2d6aGxZzxtDR/2YAnA1
 qc7pIoiVz29BJyXm8pfq6JRuuDr9shiictBKy8kDUogddYKgffcigGC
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


