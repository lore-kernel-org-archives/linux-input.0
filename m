Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416668;
	b=CAdF0cEf52ELLP1YXi/nRJC+ZoU3i5RH14V+/kw5wLmY48PQezIzFvYqPsQpitqq3wBs
	 xWucuhnrMa3Wiw2r1nSdUhk+eIueqJBNkRDwqT/fYf+rt9jCtWUPT3qOIDNO/xQcblyqN
	 OHu2RB5FAWB/PlRdZbhQN1rh6deGfpZwZ61cSgHYveWe38wZTxEjGdxLDwLzEU5XIbz4w
	 JZhYsx1OZIqBJ5PtkhOEG21SnHhf3UoeA1+pit3efRQ1+wlt5lqxb/7Q7YGmQKnyqJ6TU
	 vEfx8XXggulg1SWFOpYEKKPCLrJ+DiMzBO7W0NY/kVqVEEz6oI+qqyEmClwMseuDuqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Kp7At6l59KM2feWv+5ldp5xIWVII9weg6T9sjqX2SA8=;
	b=Er5dq/9szcsLAzGU9DnqW0B+inNndnyE5QfqjLHYicfa6sfT1uiryUf0jof55fIAiRnB
	 +2LwudGYgfwkcgKUR/Mb+Jl2Lu/4Y8+1cxBQlhvDjtgrzwmOsC2fgPdnXn8/5BcgYql5B
	 X39cT72DavkEaLITfvdNnOqwShkQ5fJINZU0z394bvGRlnDAZFXa3Po+5NIuvYLW/Z2hG
	 /8M5igQPaQ0cAldm1AnPRnuqN2sPgBoyU2SfAAaT9Yfe9P9U4bZx1z4W5a6s73W9gB2hj
	 zrBIAZiU9gL7cmy90XADgF1YBLsMXS9Iwm0xx1emiVSC+zFp7ForBf5X2j7IuRc60Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXu1S72N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811E6606A687;
	Fri,  4 Dec 2026 20:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXu1S72N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796416668;
	b=2RLlZPLAqayK+NJqpsSK+ev5upTakz6jgf1bTWG5pdhrK1RScEPjqBbV7r4YXi/ywDom
	 kHn2bQF/yTWfIED9aWisWb8eLMAE4wID7mqpA3an7nGb16MExS/e8OmXazLE4Ywsavolz
	 6UufNJ4U43TjUVZSK3zp1WfKHSK7llU1ObqYXnIbqYDNybXApmxoCwiYJHsAuyDYRlIkX
	 OhWz0oSRU1ucZZbLyfFQgHMzF7kx+axJEP/k0sjrUQeM2lt1PgUyzmRb3zh7iAF87+SHR
	 bzu1QLbU4cRjC7Dr4Bc6CFIcPkHJTAePkzIovc9v8t+yPQc75gl8U5fV6kHppmgoiYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796416668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Kp7At6l59KM2feWv+5ldp5xIWVII9weg6T9sjqX2SA8=;
	b=bkJtvTJ8XvbVv3GeRfOYk02skYYR31qvSb3uyU5/HIgt7Bbjhpy7L+6sGEhsjtdU2UBz
	 77iBE3eWmzCkki0NgSbFiJFPTNlBWTDH7gDfop8jqadnlLU5gF0U26zcuaQ5z581V4hOJ
	 nURxECARGfWra4qcHNBYSgfmIu2xwDOWSuKayng8TysrQYwVJiO7Z+cdIpMEwzhtHD8HX
	 hr5P26TrCtyvmfube/ocVSum0zmq34bILxxN7sYaEfhRuKpZvAAUPU2AtuGryGTo5SxMR
	 QcB19oYD9J6w9K9gG3oVOgSKC6OB9P03/Kc8rAvgnH9MKIJyOfQ9rlVajxDD2vRyfWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90A651F00A14;
	Fri,  4 Dec 2026 20:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416668;
	bh=Kp7At6l59KM2feWv+5ldp5xIWVII9weg6T9sjqX2SA8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NXu1S72NdKqosw6A4HP0niVXQxE9bY+xJtda2F1jGz+Hjh+LftCEbCBzVu6+hMmkV
	 292SvG7l6Klhp8s4AchYcRxxILxAti3OHo21+QO7lvyCeBMIlX2yxs1baJounweSfs
	 OpES+UIV5ZgPwSj/KCxPfWqe+yIderNnWnR+7Q4X86n3tFXIh1iLPjMmYx1+lKZ9uY
	 3T2pNo2WJBidiEcLAFZZ+ol+9oRbjcxSbXpfhbGteYbq/rIRPxZ+8/CPgzNz+HNU7w
	 5bd/ledW+K+ji6rG2zz3vbWc6JLHqFBlxRvlD0HJngLCoxuf+wN4tn6X77D9L2sZf3
	 eOwgF2DdnUmTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2337450042;
	Fri,  4 Dec 2026 20:37:47 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 21:36:58 +0100
Subject: [PATCH v2 4/4] selftests/hid: test a report longer than its
 descriptor declares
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
Message-Id: <20261204-hid-bpf-event-buffer-v2-4-188e8e960231@proton.me>
References: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
In-Reply-To: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796416619; l=4995;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=FoA7iBnMcffVb33s5MQC5nT3HM+iKAlYLByM5CoGLG0=;
 b=xO0/BkKv9ajD1JwYWbFojwbGUaFqM4+66QHoJHrU9kFCSyhS5mhXRi/Cf30Qxtf1yk8fbCYP6
 ExQtOUt6AESDaZD9Gsngmc1OkX/FVZ5AH+cTaOTu7A8jDNrRaDnn6+/
X-Developer-Key: i=yassine.ouamer@proton.me; a=ed25519;
 pk=gkJ91ZESe2vybH06g6rhwkRKLj/Uh2p1mvCXczI4azU=
X-Endpoint-Received: by B4 Relay for yassine.ouamer@proton.me/20261202 with
 auth_id=1727
X-Original-From: Yassine Ouamer <yassine.ouamer@proton.me>
Reply-To: yassine.ouamer@proton.me
Content-Transfer-Encoding: 7bit

From: Yassine Ouamer <yassine.ouamer@proton.me>

Inject a 128-byte report into a device whose longest declared report
is far shorter, with a hid_device_event program attached: the program
must still run, and hidraw must get the report cut to the HID-BPF
buffer. Do the same with a program that sets ctx->size to 0, which
keeps the size the report came with: hidraw must still get the report
cut.

Without "HID: bpf: don't copy a report longer than the device event
buffer", KASAN reports a slab-out-of-bounds write in
dispatch_hid_bpf_device_event() and both tests fail. If only the size
given to the programs is cut, the second one fails: the HID core gets
the buffer with the device's size and drops the report, so hidraw gets
nothing.

The bug was found while writing a HID-BPF program for that device; the
analysis, this change and its commit message were written with an AI
coding assistant (Claude, by Anthropic).

Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
 tools/testing/selftests/hid/hid_bpf.c   | 70 +++++++++++++++++++++++++++++++++
 tools/testing/selftests/hid/progs/hid.c | 22 +++++++++++
 2 files changed, 92 insertions(+)

diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selftests/hid/hid_bpf.c
index 568d84e0eeaa..29be6019e5e1 100644
--- a/tools/testing/selftests/hid/hid_bpf.c
+++ b/tools/testing/selftests/hid/hid_bpf.c
@@ -1083,6 +1083,76 @@ TEST_F(hid_bpf, test_rdesc_fixup_refused_device_event)
 	ASSERT_EQ(buf[2], 47);
 }
 
+/*
+ * A device may send a report longer than its report descriptor declares,
+ * and so longer than the buffer HID-BPF gives its programs: the programs
+ * get what fits, and so does hidraw.
+ */
+TEST_F(hid_bpf, test_device_event_oversized_report)
+{
+	const struct test_program progs[] = {
+		{ .name = "hid_first_event" },
+	};
+	__u8 buf[MAX_BUF_SIZE] = {0};
+	int err;
+
+	LOAD_PROGRAMS(progs);
+
+	/* inject one event, longer than any report the descriptor declares */
+	buf[0] = 1;
+	buf[1] = 42;
+	memset(&buf[3], 0xaa, sizeof(buf) - 3);
+	uhid_send_event(_metadata, &self->hid, buf, sizeof(buf));
+
+	/* check that hid_first_event() was executed */
+	ASSERT_EQ(self->skel->data->callback_check, 42) TH_LOG("callback_check1");
+
+	/* read the data from hidraw: cut to the buffer */
+	memset(buf, 0, sizeof(buf));
+	err = read(self->hidraw_fd, buf, sizeof(buf));
+	ASSERT_GT(err, 0) TH_LOG("read_hidraw");
+	ASSERT_LT(err, sizeof(buf)) TH_LOG("read_hidraw");
+	ASSERT_EQ(buf[0], 1);
+	ASSERT_EQ(buf[2], 47);
+	ASSERT_EQ(buf[err - 1], 0xaa);
+}
+
+/*
+ * Same, with a program that sets ctx->size to 0, which keeps the size the
+ * report came with: that size must be the one cut to the buffer, not the
+ * device's. Otherwise the HID core gets the buffer with the device's size:
+ * hid_report_raw_event() drops the report, so hidraw gets nothing, but
+ * hid_dump_report() and a driver's raw_event() read past the buffer.
+ */
+TEST_F(hid_bpf, test_device_event_oversized_report_zero_size)
+{
+	const struct test_program progs[] = {
+		{ .name = "hid_zero_size_event" },
+	};
+	__u8 buf[MAX_BUF_SIZE] = {0};
+	int err;
+
+	LOAD_PROGRAMS(progs);
+
+	/* inject one event, longer than any report the descriptor declares */
+	buf[0] = 1;
+	buf[1] = 42;
+	memset(&buf[3], 0xaa, sizeof(buf) - 3);
+	uhid_send_event(_metadata, &self->hid, buf, sizeof(buf));
+
+	/* check that hid_zero_size_event() was executed */
+	ASSERT_EQ(self->skel->data->callback_check, 42) TH_LOG("callback_check1");
+
+	/* read the data from hidraw: cut to the buffer */
+	memset(buf, 0, sizeof(buf));
+	err = read(self->hidraw_fd, buf, sizeof(buf));
+	ASSERT_GT(err, 0) TH_LOG("read_hidraw");
+	ASSERT_LT(err, sizeof(buf)) TH_LOG("read_hidraw");
+	ASSERT_EQ(buf[0], 1);
+	ASSERT_EQ(buf[2], 47);
+	ASSERT_EQ(buf[err - 1], 0xaa);
+}
+
 static int libbpf_print_fn(enum libbpf_print_level level,
 			   const char *format, va_list args)
 {
diff --git a/tools/testing/selftests/hid/progs/hid.c b/tools/testing/selftests/hid/progs/hid.c
index 88aa122f4d94..10567ffc01ce 100644
--- a/tools/testing/selftests/hid/progs/hid.c
+++ b/tools/testing/selftests/hid/progs/hid.c
@@ -96,6 +96,28 @@ struct hid_bpf_ops change_report_id = {
 	.hid_device_event = (void *)hid_change_report_id,
 };
 
+SEC("?struct_ops/hid_device_event")
+int BPF_PROG(hid_zero_size_event, struct hid_bpf_ctx *hid_ctx, enum hid_report_type type)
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
+	/* 0 keeps the size the report came with */
+	hid_ctx->size = 0;
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct hid_bpf_ops zero_size_event = {
+	.hid_device_event = (void *)hid_zero_size_event,
+};
+
 struct hid_hw_request_syscall_args {
 	/* data needs to come at offset 0 so we can use it in calls */
 	__u8 data[128];

-- 
2.53.0


