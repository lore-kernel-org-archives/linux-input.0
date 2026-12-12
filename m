Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797062668;
	b=xRp6t51nZrXKCk/OzTeVjI/bkiNZPHQDJIAaIl9j9d+RiBgkRGGF0lrFBhT+DB3igmCn
	 537Y8DkdXBPiNlb9DRAJQjv4jDVk5JEWIl89FmMJClgFTFBToMqf5PtjeTzPgL4nrtJlH
	 WlQsmVZ88mQY44wT/N+MFUa5xpnvsN3Er8kwJZFVYmVAO0p0yOubmwHKcTYls6FYzkLJc
	 lJ1QOIhN900dNvbgRYEcS8UJcMZQUf5oXA/O5h2NV5JX6ULIwlaEDN7ZjmK3XkPq3RAV/
	 UWO0ql9t/5KbtifEFkATmMLtFHZZ+QIUyOl9YVK/dyhMrjds47e7ftCe6xBRtxoxTKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aNZLelx04wf6oYJJjh5VOWRTWB9K52dHWy5lETLsKWU=;
	b=P1c/cWhZAyglSLO6SiRTJQZd7pM32C+aT7S4PrTsceJSA6d7+9zXpKMwsN6ChjxDxX4c
	 bze97tuY/xi+Y2TFr3optJ865MPxnL3ezF5OorNWrbxv3KENKXH1wZGRkb0mW3zSqKAuj
	 CsRuDOHFuQetSd3gS7r60lxY5LySKPe8Q0pViN4TsDTshGQVZGExPEpQs7+11JGUwza37
	 h4znYmVAG5X6AToWbSvA1nb5oxGaiqpLLEsleR/sluo1qR3J0KytySVjx43aSjyIOZKVb
	 Bkx4jj3KBzBEk1ho62P0qBHjVayWORY4oVqJSFbir4jM0E/CheJjBkDBnAS4L0DBXsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px3qDLCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A56606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 08:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px3qDLCB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797062668;
	b=lNQ7p4UZ04E1KOtgUaAh6Qn4sZwNst9jjMsOvD+MDSoi9Z2xL5UwszaFNQ16bdWoD/kx
	 50XlKihCsT7kx49q4ux4QnhHEdhxcoceIa2clqOEel/WQ5r+Zlc5QBTZ9KgYxKNtSKlkB
	 xE/1903MqT1jE1Usk3hL/F9pERPkVDaDowOoVs5B6umzMaXjh7/4k3/4sAxX/JwaJ8Gsj
	 lLdQjLqT7oB2TKLdNwn3Es6pNF6CLTmPpJ64AlRRttf6u5EWEDbsrvJApYOUKBz13Fo6o
	 lGu+88Qa3U1Xpv6w2ZNjuij148KO6tg76MwhETqXsb6FSaFqwyB2W3qpUBNpgXmDIxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797062668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aNZLelx04wf6oYJJjh5VOWRTWB9K52dHWy5lETLsKWU=;
	b=xdBb51QQzSoaCwoyf4zAZqdF3l+nrtWRsvsD5o6IHkRHRu36WIqsb1il0iphUEIdfKyJ
	 Kwg6DSD74CCjsLI9PjRC1bCZKqzoRZnniqnkrzh5wVM5G2Uu/Le5b8pcbGhZkiSYM5Qxe
	 RvYebJSCCRQqhDcGHlFhamfL2VtwuyE7H2W6aJxI/fdbYiw5AeatGck874faND2QTLGvZ
	 NEE6ZSxOMxktYqWqj4+ctxKQ4ZyYEWwtP/GA9zx3y/oy80BQeC6zebcFKkqibphGIb1zC
	 yOh/1ldydH0/Xio73I93iLWfp7cMQu1ti9ASygglU2n0Tn8ylSbjlWfNuBp700q8yHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E261F1F00936;
	Sat, 12 Dec 2026 08:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797062668;
	bh=aNZLelx04wf6oYJJjh5VOWRTWB9K52dHWy5lETLsKWU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Px3qDLCBICwcByaamoD8+XYTDMpB+xS94TQM6M7WMa/Lgso48I4R3RnLRxaKwfYUv
	 fGm4JfcPKuphTq14MNGQGeiB+2V1XFzHzI4CMmqJ6r7PrFwcFz30OcN5fV0dWXJTsA
	 4/yWdvlQczXjhzlPRyt88geZ4WhResRE6Fk77JnakaV1r6ujO4kxAVpOQAuVgeUdNT
	 9V/bdeS5JX6lsdB7dPPCJ1e/qPy+wVS4nkceIAGfdxzdv0J8E/u/1K49jscX6iPYXS
	 4YqR6aXfFL7Jy0y7qf4X0qtjN/s2PN8stc5KyK5xPYWQMxpTsXw3iUZxgK2681ti17
	 c9wcgicfR6tGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C3CB52D2C;
	Sat, 12 Dec 2026 08:04:27 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 16:04:27 +0800
Subject: [PATCH] HID: intel-ish-hid: ipc: Copy only buffer_length bytes in
 _ishtp_read()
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
Message-Id: <20261212-ishtp-read-tail-v1-1-4429d7a746a6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAoAHWsC/2WMTQoCMQxGrzJkbWBa1IJXERdpJmMjUoemijDM3
 W116fJ9P28Fk6JicBpWKPJS00du4HYDcKJ8FdSpMfjRH50fA6qlumARmrCS3jEeAgdHfmbZQ3s
 tRWZ9f43ny4/tGW/CtWv6IpIJxkKZU4/+hK2GbfsA+fRta5oAAAA=
X-Change-ID: 20261207-ishtp-read-tail-b57c71a2fce4
To: Jiri Kosina <jikos@kernel.org>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Benjamin Tissoires <bentiss@kernel.org>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-input@vger.kernel.org, 
 Zhang Lixu <lixu.zhang@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797062666; l=1845;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=lOO4ozBvQax0bCH6aIA6E1O8zlhFWUrm0HdqxXkqj9Y=;
 b=Rzc2/hI2bTF0upTo4+CnKAKD5ZYTw1v07AeYskgTDSIbP/ggiPITm83JZt6xWDLlbqwyw5Yh7
 I0xx6/W0oX7BaZSqVd+juVscr5lQyerYn/1w4Y7LDrlz+Xkw9NSYlb+
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

_ishtp_read() copies a fragment from the IPC registers in 32-bit words.
If the length is not a multiple of 4, the last store writes up to 3
bytes past buffer_length.

recv_ishtp_cl_msg() checks only that a client fragment fits in its
receive buffer. A fragment that reaches the end of the buffer can then
write past it. This only happens if the buffer size or an earlier
fragment length is not a multiple of 4.

Copy the last partial word with memcpy(), as mei_me_read_slots() does.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: ae02e5d40d5f ("HID: intel-ish-hid: ipc layer")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/hid/intel-ish-hid/ipc/ipc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/intel-ish-hid/ipc/ipc.c b/drivers/hid/intel-ish-hid/ipc/ipc.c
index 1b2b0e05f7b7..67e5802c7a84 100644
--- a/drivers/hid/intel-ish-hid/ipc/ipc.c
+++ b/drivers/hid/intel-ish-hid/ipc/ipc.c
@@ -252,9 +252,16 @@ static int _ishtp_read(struct ishtp_device *dev, unsigned char *buffer,
 	uint32_t	msg_offs;
 
 	msg_offs = IPC_REG_ISH2HOST_MSG + sizeof(struct ishtp_msg_hdr);
-	for (i = 0; i < buffer_length; i += sizeof(uint32_t))
+	for (i = 0; i + sizeof(uint32_t) <= buffer_length;
+	     i += sizeof(uint32_t))
 		*r_buf++ = ish_reg_read(dev, msg_offs + i);
 
+	if (i < buffer_length) {
+		u32 tail = ish_reg_read(dev, msg_offs + i);
+
+		memcpy(r_buf, &tail, buffer_length - i);
+	}
+
 	return 0;
 }
 

---
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 20261207-ishtp-read-tail-b57c71a2fce4

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


