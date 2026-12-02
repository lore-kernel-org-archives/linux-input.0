Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796246613;
	b=NYkNOcdLZgA6RncAFx0LJrdsaXxtLJOjhRyCTc3ofNkJnmHV6Vpl53EVrhD1Mi1h6WeP
	 OgQkqwq7UoU28p8KRcriAdutbYApJOTOza+SgLP/MqkETvOU+rjVfkMnk6uDqAhQx7UOz
	 ggL+PiBBR7rKq2CHMZCDbb7yRSwvfXrbT8rcAOK6YyiVr9gqpKZMsO4cp2xpkPGFMD+xc
	 VQ7fMxS9mlc6FNEv5aWPKK/UyoKEgf8h/BCgrFLEZSrt++Oz+oIYdC2DQk9Zx51vCR8Xv
	 LgfJ93MuYXIfke9VhvlUIYni4k9rCmQb8EIOi9QY6tONRbqxVdMECXtDUehs5Va0H8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y2yMwUyFeoWhJEwaje0ZM/6KVeXO+5wMYybQemWvuHI=;
	b=OCfTRfWN8VBe+h+IwKmQJRVRrSy5v2/NNr7yOjXNoYFhCqVkw80h/SyyRgWxIIK/VEZ7
	 JMZp3dMw7/8OOz+SQmr8ckj0cptarc3hbB1pZhxKF1dVGdLcDLSm867S/DNU2zhCnN7i0
	 mJJjrtmNZxSgX//nSPRPMEuJQsu2Ynb7y02XNC6355fAvnnp3LnxMiILE0NccfXsRBuiM
	 GyZs1CasO9iR6xbrygC14nqjOwaBKaexRxkewtwot9l1Gnu85rs5VPLYNDhKB/TLdM3/i
	 6i/1iTDmDaZYU01NV4HHKigOvUdHZgU62PiQ+EIEFQeA/rQii2lnT4CT2sRvfI87Fgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5sE8G31;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE50606A330;
	Wed,  2 Dec 2026 21:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5sE8G31
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796246612;
	b=hCv0b6Q4CwdX42aI58/qI/Ky5soev97Zx56E/cmmFTvqtJTK9mK2/lsYVhcIAMMctRlr
	 kKQSW4DUR4OrPMghrbW1VM8LbsTGj09o7bFSVTJbbzcAXwiNgUeQ6mJB69ebzrzy9tr20
	 wYZVrMiS0SSnKcAaMa8M71h/VN+VwV4yvJO+IxAef33PFKz/W0Kg3z1YVZhrHJaOv78Bz
	 4ALj+5r8f0WWLNDPhc6Yz9TcS3njtx//NM1Dg/60M1VKivU1t6SnnWH7ZUMY4tS8O31JP
	 Vh87UScOdL3i+zYvrR0Ko03LYwzPNehK3zbKacSq72PXzPUoHnxqVQIThO/JeJBkaOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796246612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y2yMwUyFeoWhJEwaje0ZM/6KVeXO+5wMYybQemWvuHI=;
	b=bkmltojQUF91vbB9u4mOziwk4Q7Hbc/tIwnaijBifmXXII1aDM9z3YYZgZyfapAh4lQG
	 BLLe/MIsMUplk6R6HpiTe0X08qsLAhg+O5NF3WyLMK9yBZ3PtYNtJc1vkSh7oyEE0COj9
	 PFDcrkSHgi9hTuPCDEWztH3aT6tS5b5RGCw1sUJIcj4wXLzfbWmJN6SNNAl2sik+OgRQq
	 ZIiuyXfFrrevujoDJqWKq891MP+t+eYBWVou1KKcjhR3U+4+UB+W62oF5sr/p4QMDWUwZ
	 d0N0ahN+KK9oDJVsY/nGrZ1oRlD2vQi5XPaoh0iU+PqXaTCBFqmvMlTQteUOfMcZRQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CA171F00923;
	Wed,  2 Dec 2026 21:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246612;
	bh=Y2yMwUyFeoWhJEwaje0ZM/6KVeXO+5wMYybQemWvuHI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n5sE8G31iaLhjRp7PVROiCxbUaqK3o/EBNd3ggeXl31WngjoQyBIY+mmnkHS6iKlZ
	 7R9AoJCWZ4JudNMdG34pJRHZKZymSWCBIozbtoZkNHxTwEM0iKyaM4x97oNKVjhRLy
	 ZypJtDGjz1lB7ofPsjmSmUPJv96p1i25dvD0SETEaMEfwj3+lHJEUCRt7JYPZuf2fv
	 iJ3cs9lBjv6PSa+3eafjptEkCYSPrVHDRFgS6kujZ77rb2u0jNXE9yEGLFqXa1NZIk
	 sEbevmh20b+6i/5Md8vIRY6GhfjO//pFs5Qs7itTX0V/EOHbr057tVPFAVh9dvd2Cu
	 RXdqvXjbkmSNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 079924F685;
	Wed,  2 Dec 2026 21:23:20 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Wed, 02 Dec 2026 22:22:31 +0100
Subject: [PATCH 4/4] selftests/hid: test a report longer than its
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
Message-Id: <20261202-hid-bpf-event-buffer-v1-4-53e3b6ce8336@proton.me>
References: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
In-Reply-To: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796246553; l=2319;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=tH6UBc5MFicb4lpR6aYK8dzEpASYP5Ue+JhdwUXY4sA=;
 b=CF9RihPJBIaO/IVNYTC3TuVgvj+zrGSDGYpKQh+iBNqDfYqxMXiEX7lp5iS03qXTeOt6St2ZD
 bL6oxlUyVM0BlaC1SEtOrC3hBv5cmBTMAbXXYV+yV0/JL4dxrsg574x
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
buffer. Without "HID: bpf: don't copy a report longer than the device
event buffer", KASAN reports a slab-out-of-bounds write in
dispatch_hid_bpf_device_event() and hidraw gets the whole report.

The bug was found while writing a HID-BPF program for that device; the
analysis, this change and its commit message were written with an AI
coding assistant (Claude, by Anthropic).

Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
 tools/testing/selftests/hid/hid_bpf.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selftests/hid/hid_bpf.c
index 568d84e0eeaa..341f74a7d6f2 100644
--- a/tools/testing/selftests/hid/hid_bpf.c
+++ b/tools/testing/selftests/hid/hid_bpf.c
@@ -1083,6 +1083,40 @@ TEST_F(hid_bpf, test_rdesc_fixup_refused_device_event)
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
 static int libbpf_print_fn(enum libbpf_print_level level,
 			   const char *format, va_list args)
 {

-- 
2.53.0


