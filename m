Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933886;
	b=nSaMD5CitNpIAjEZUkiQHglCKVe3u5CHW5JGwJhcbRtot1iKkNMCyaDd6TUXyvX8Sya9
	 I+kIprtFPubylZpVQGTUDFOqZs2muXGJ/wnOu6Kv+xHuqS5Fwk4tKiBK8sajejoCyt67A
	 lWJxyRycxBX14YAXWtqgg8UUrUkfMGMvfJTKVBBPn77a+mx+zPooWssrTH4GlaAs0Jjn1
	 yU0kFb86JMWg5mdbc6e5NryG40J8y7U7beOAPNA2YgEg1s3UMY8Gr7fB8iQ0cyd2GDWJR
	 0bRSO8B76MA0kTk+Uid+jntvCBv+C3IV47AtbmruKYeIB191fpF+v7saAaHiT2pVtjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vL6GuBawC2p+lXEzo43EA6jmNunnzJ6vXs/wE8bsqSQ=;
	b=tMRiiN+U8PNdEktGkrHQJz0NajFHaNN9ZzEvwlhMb8J6StCU/qpUUAgvQdOGUeGkAItd
	 Gmo69fZC/g+k8OhZm8vTnYrVIyxHYTEWlMEKg2P8+YNyeTqEpJbB8hAim2JtAMG/Wd2pz
	 sKTvN440r3sRbwXDLm4tOtPy+YkuWrbpXFBBKFABROX2oF0bb40TUBg0X2hnZhxWU9p9a
	 rTqymJORqPYJKaA8ziAjUMaXf+ryEEftbb7XXwpWGWudpqZOF1FtfmOv2+XXCaxxt+J0Y
	 3HZP7yHXh8fxLv9SD4DLlL1SYdBqanRFyPfXQXILdt38uWIc50AQC2zkOfkKoy6lVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJCu92F8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CFB606A331;
	Thu, 10 Dec 2026 20:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJCu92F8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39FD1F00936;
	Thu, 10 Dec 2026 20:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933885;
	bh=vL6GuBawC2p+lXEzo43EA6jmNunnzJ6vXs/wE8bsqSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GJCu92F8iYmLWUwenkrgawkqLVi7tv8LijRGIDK7s4z+MI+eXdAiDIAriapxdlUqE
	 Twomf8aJXuWpnejXixDGA7UBh1MMVaRMqO/1931SYsAuwMlsod8dtS/mfEO/Eilpqz
	 mf7wXx8DIXFtAScGhn2o/j7sGRkchgT+G/SJr6ebCWVy1TMsIl7U5T6UXzbs3Cz1Ur
	 ivAhnQ5kBPr8fUxHQ6S6sO/YG9wH2Ee5d8Lj6No1ziWR8kmYs7EZko2gxRISNY8Xg1
	 JK/OUt4N+20bz29UDjxAWacf65T1OTOmi5RCaH7D3HiE9ITQCA/4toE4lPwjpqyHmC
	 FI7wJ0vGNVJOg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Subject: [RESEND v2 06/10] HID: hyperv: Validate VMBus packet and payload bounds on receive
Date: Thu, 10 Dec 2026 20:16:17 +0000
Message-ID: <20261210201714.3623433-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201714.3623433-1-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mousevsc_on_receive() dereferences pipe_msg and hid_msg_hdr without
verifying hv_pkt_datalen(packet), passes the untrusted pipe_msg->size
to mousevsc_on_receive_device_info() without checking that the VMBus
packet actually contains pipe_msg->size bytes, and copies up to
sizeof(input_dev->input_buf) (16 KiB) from input_report->buffer in
SYNTH_HID_INPUT_REPORT without checking input_report->header.size
against the received packet buffer.

Validate that hv_pkt_datalen(packet) covers the pipe and SynthHID
headers, that pipe_msg->size fits within the received VMBus packet, and
that input_report->header.size fits within pipe_msg->size.

Fixes: b95f5bcb811e ("HID: Move the hid-hyperv driver out of staging")
Fixes: 934b7778aa7b ("HID: hyperv: validate initial device info bounds")
Closes: https://sashiko.dev/#/bug/linux-03d64dd2-820e-44e2-ba9e-b4a70f1e55ec
Cc: stable@vger.kernel.org
Reviewed-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/hid/hid-hyperv.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/hid/hid-hyperv.c b/drivers/hid/hid-hyperv.c
index cfc061dbdd24..1de03e38f363 100644
--- a/drivers/hid/hid-hyperv.c
+++ b/drivers/hid/hid-hyperv.c
@@ -272,14 +272,22 @@ static void mousevsc_on_receive(struct hv_device *device,
 	struct synthhid_msg_hdr *hid_msg_hdr;
 	struct mousevsc_dev *input_dev = hv_get_drvdata(device);
 	struct synthhid_input_report *input_report;
+	u32 pkt_len = hv_pkt_datalen(packet);
 	size_t len;
 
+	if (pkt_len < sizeof(struct pipe_prt_msg) + sizeof(struct synthhid_msg_hdr))
+		return;
+
 	pipe_msg = (struct pipe_prt_msg *)((unsigned long)packet +
 						(packet->offset8 << 3));
 
 	if (pipe_msg->type != PIPE_MESSAGE_DATA)
 		return;
 
+	if (pipe_msg->size < sizeof(struct synthhid_msg_hdr) ||
+	    pipe_msg->size > pkt_len - sizeof(struct pipe_prt_msg))
+		return;
+
 	hid_msg_hdr = (struct synthhid_msg_hdr *)pipe_msg->data;
 
 	switch (hid_msg_hdr->type) {
@@ -317,6 +325,10 @@ static void mousevsc_on_receive(struct hv_device *device,
 		if (!input_dev->init_complete)
 			break;
 
+		if (input_report->header.size >
+		    pipe_msg->size - sizeof(*input_report))
+			break;
+
 		len = min(input_report->header.size,
 			  (u32)sizeof(input_dev->input_buf));
 		memcpy(input_dev->input_buf, input_report->buffer, len);
-- 
2.56.1.987.g2ec0ab4260-goog

