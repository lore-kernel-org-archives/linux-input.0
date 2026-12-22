Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968240;
	b=S7HIHiC8EfwMPZbRe02W8FRUrue2ERnqqy5Am14mBIZkH7+GdnkzI4z2ficqMorV1L1a
	 IOMWvV0gfrmdthebf2Ukw2YmcZG5+q9iw1Mo7sRy3WnrRNPqB0dnxP/cFXC/7bnRM1voP
	 vxJh2H9i8z1l2RVdZKHC1peznUqOdPxkQCJLLalb6c8VAXkJ4Z2F4xsuQJKJVWJpbzYQk
	 b2FLfA7113+fmLfmehiLgm2JM6sGjzgy8kXAOlJuZc2ms3HO/HmNV9+psCQcTF2MH5JIf
	 NkiMS5FpDJsEhClFev1a8hmb5eFNZKqQo7wfousRRK26wTvH3o6ympL5UlPV9fgpjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968240;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wpXGFc/ZEzkPk9CbwMEUDfp8pJbtEnDCYYL5K2ZpQ7s=;
	b=fPnaT4a63/0Pk98pOlZU3lA84LxPvWeNYdlVujC59BYfXTFWgIej3YIIhRJjshlGaqtG
	 fj7/admg8F8MSch9pgrwArjMuoN7PN3ajeByENtptj9LSsNu4RgCBlgZgSkiFuE1N1OXV
	 +n8fUiNiv30g9Utg361FwxdVaIZJAWnV2vducTmGLWogMYJSIR9P2FCJH/wGzbf8vUILD
	 aFV8ITRhkrUzilzTE30GRIEAwN/MIcmKp372t836ro9YKjitWaWptup/gtFzRZinpbBcj
	 RhIDad8KFiwuKEMetmsC7m8s4U0mtWVkIhszBkPx1STtDJIAL0z8nD6CTyonJDCsyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfLU6UED;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9446C606A334;
	Tue, 22 Dec 2026 19:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfLU6UED
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5151F000DB;
	Tue, 22 Dec 2026 19:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968240;
	bh=wpXGFc/ZEzkPk9CbwMEUDfp8pJbtEnDCYYL5K2ZpQ7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PfLU6UEDh4qDL5aewNLUKgquWGVXXMwYDethmQQtpqcgxE//9mRGr9geGPwMyjggd
	 XImrQhkhD7YB9YLBaCci4uc5e+nvEg8DnQHoDMyCd/GA6FA/lQx9g/kqXxNDP54U9H
	 1IlSB7KjZWNvRRFSn3npQougHqYa4G8boEGoXcP4rigY/UQVOuHcCt4V7i7PEYuYzy
	 LgMlLkPJk2WqBNL/Xi7YguxiF18nNPP4kXH4t6q7NSryVjSWrI7R8LDacLq3QW9Ith
	 nhiuaBtnUJVN0A85qTAGuPOI2lZWqpahvAaDfICzl80IIdRClJO2Tru5fwpRBzGF8r
	 M7uAaXBwz4aIw==
From: bentiss@kernel.org
Date: Tue, 22 Dec 2026 20:36:10 +0100
Subject: [PATCH 19/20] selftests/hid: test a device event on a refused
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-wip-hid-bpf-fixes-v1-19-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=6215;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=pZ9AGo+5CUpYg3QCSiSTU3E23F94lJ5CukHZ1h08P28=;
 b=l8WHg4VHil1KeAEYO/OuRBtl/Jl5En59ES3xRuCnG5bp/+xHQAdU6Ub19s1sFQVrUO2fVp2Mj
 pikGOBq1cyoDU0kitPCfFi+hPY6tOy2vzKN7KdFMm3Kkcc4e2xV5nJI
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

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
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 tools/testing/selftests/hid/hid_bpf.c   | 73 +++++++++++++++++++++++++++++++++
 tools/testing/selftests/hid/progs/hid.c | 53 ++++++++++++++++++++++++
 2 files changed, 126 insertions(+)

diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selftests/hid/hid_bpf.c
index d777c53339a6..d49c04fe51a3 100644
--- a/tools/testing/selftests/hid/hid_bpf.c
+++ b/tools/testing/selftests/hid/hid_bpf.c
@@ -1261,6 +1261,79 @@ TEST_F(hid_bpf, test_device_event_oversized_report_zero_size)
 	ASSERT_EQ(buf[err - 1], 0xaa);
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
+	err = uhid_start_listener(_metadata, &self->hid);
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
index 5f26124f1da3..4b8989716cc7 100644
--- a/tools/testing/selftests/hid/progs/hid.c
+++ b/tools/testing/selftests/hid/progs/hid.c
@@ -662,6 +662,59 @@ struct hid_bpf_ops test_infinite_loop_input_report = {
 	.hid_device_event = (void *)hid_test_infinite_loop_input_report,
 };
 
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
+
 /*
  * A hid_device_event program that keeps running until userspace tells it
  * its link has been detached, or for one second: tells whether the detach

-- 
2.56.1

