Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968229;
	b=ZmyrSPToAknh6ei4pW5BpzR8iXlzTzEkA/w7dviSxzh9ic24NymZ+nePz5Ogvhj+pcjK
	 oHjmhJqTPwW3m6vIUemHKKHUlK96yynNG9NQYH5vwbmfREy+UfFmzaKqfqIQSxZHU54qp
	 ONiKVNvXB3k4UJ5Wu40IjYTU9uwVH/FLWiX6PzHUnshboNyiX0qys5XTDLKrQmaUjldRi
	 0YWFrq03doAD/C9andqoL6XJ/vUsPqZsy1F1Zlpbbj5EDjClZ5y+Wg2WS7ZNBF6QsKIGe
	 uBGtQBTp4F0s/4gLm6RzYoap/nsGhNgAPqtoECUiMYH9PNAYOZdWrX8peR6XTcdKcrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968229;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0wC7IqEIabZOm9vTOIABi20l6bjp/v7zyd/JfEBV1D0=;
	b=otJHNH8gsSyTcmJx7zjhA0yHhhR8V9x89HI+zJmeHfYCNy+7E4BiBi2QkEe/jnFFJAM5
	 E3jpLGcUtsnKO8YtdeWWYgXMo0J0LK4xgfv93fi2gvvpP4NlETP5t18gSgRKwBdrqCOly
	 YWFnpo3ddO/hDD9CoG8NLmC2T/whrXIUQ8mBpw74H9bhv9eGy1ber3iAl6vFw0ezi8Xya
	 y9wfYEGsCwUnAGDuzMNvl4bVfM3OwOev8E9QU2W3l4njZyHzooQkR9uRoU0oN5b0WtID+
	 PA+nq9gytGaJ3OrLKy6XV3WATjsRcAoV71FcdZDr/sMEVR32P4InP9m1WviZyn1N0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASek19xo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937FD606A697;
	Tue, 22 Dec 2026 19:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASek19xo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1381F000E4;
	Tue, 22 Dec 2026 19:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968229;
	bh=0wC7IqEIabZOm9vTOIABi20l6bjp/v7zyd/JfEBV1D0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ASek19xob4NrmH7shMLJsMgsYYNs60EKOv0WbQTx5Q/Tv9xG+y9MaGMOHw9E5BTZY
	 l/wOh9R7chd9xfRwu1yK/P4HjcoiRoQOJvolk4CO8Lg9NXtDeKhLDrA2V3AAhovsLw
	 BZqz8eDJQS6UT3Al0mgLbUHie5pkd5FlmrUu5SFqbI3h5q2BzD0UaOulrLYxc+WGwU
	 aIcvGwwFlY/Njd5jGxreAIJ93u1AEZklHEN+rRE3ywQjTkKSBJGcm5d/j9QQ707OQU
	 KRx6K2Hcj8mClUDXikLtm/drnfzqnsSlwaTXYeDxR7ZJhlgIn/sGQyiYXFIW6fXuae
	 uuM3W/Rd6Ke+w==
From: bentiss@kernel.org
Date: Tue, 22 Dec 2026 20:36:06 +0100
Subject: [PATCH 15/20] selftests/hid: test a report longer than its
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-wip-hid-bpf-fixes-v1-15-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=5087;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=ZqkW9X0k69lCYdR7CIiQmAQStfMQ/jAgyMbyX+YeC0s=;
 b=Px4onfYPrEukg+Z1GzGqVefg/UZl3NmRH6U9qrSJXH0XhZ6pDJgUh41UrqQsmWxNptibaAnXU
 /JpGy1RO3NXDcnw9KTwJEd/p1ktiWKaFU7A2Oi2x7s3MxbTYcszF0O1
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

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
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 tools/testing/selftests/hid/hid_bpf.c   | 70 +++++++++++++++++++++++++++++++++
 tools/testing/selftests/hid/progs/hid.c | 22 +++++++++++
 2 files changed, 92 insertions(+)

diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selftests/hid/hid_bpf.c
index c73d70835b4e..d777c53339a6 100644
--- a/tools/testing/selftests/hid/hid_bpf.c
+++ b/tools/testing/selftests/hid/hid_bpf.c
@@ -1191,6 +1191,76 @@ TEST_F(hid_bpf, test_unreg_race_device_event)
 		TH_LOG("the program was still running after its detach returned");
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
index 004e3cce68b6..5f26124f1da3 100644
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
2.56.1

