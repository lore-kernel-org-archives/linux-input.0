Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181807;
	b=wkCjGQBQG/PwC9pCbYe6Nx/6wSOW2RfpkO5le14sheqD5NKuuFlBGT53nLxyDuOIUyOs
	 sNwrPSM9VGqu7fHpiBhqtb4y9TwOMGqsQbSFhoyb8mT0dhxpc3lV9RuFpdufKA69yUHwa
	 39Jkbz1AEtEHCujy1sRlWaYQDKSx0ZBzXT2gyxk4hMmN3APiMwAlpWFIn7Z+ULFhhmiMP
	 RmX1b5Un3P1Zh4DdRVEZI73mLW1Ot8PDqlPEI0tLbu8d6edhUZb41t63u7vpchYU55iwx
	 nCOewfq2WEsKLh4OmeouIVSnP82dcaiyHhTAdapQxgYtSEIhX6bMS0svHDmjSibHRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=okfb4spOLO2t9RvW2VwrFLwHLkP6VOXAOZLWWyYhgeA=;
	b=AXIPAaUvf1FUZ5bKZdpOkWPS6rwTVThUnebNzFxfeiMcLL7trR1AUwSfzZN11c2JDxUJ
	 OBpAUfeMOJkDFXD2tWG8fYE4VS3yKBVmWOaJyUoPqkoukKzh/HmSjPbRdzub9Gk1i9iWd
	 xIugZbVvCodowiMVQujrzU1rrvN3YROeUfNO84YvV9Y9mj6P5WxOKZ3UUuPyOxuqUQlmp
	 OSrPmwqzNN7zA+gBoeCnND90BZ6OA1YyeVKzUj0nep93oszXUNImCQuW1ZerD1jHSRWLM
	 U8ii8bFFsI1kBghIMOLWm4anXL02j92CWqheVuLq5VB18Grm6uDO2A6eQZvwLcZichw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQnJPg5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6580A606A329;
	Sun, 13 Dec 2026 17:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQnJPg5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F37A1F01563;
	Sun, 13 Dec 2026 17:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181807;
	bh=okfb4spOLO2t9RvW2VwrFLwHLkP6VOXAOZLWWyYhgeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQnJPg5J5cdk11emJKsQONIn9cbi6uyeFhLBwUpfTnEJWlZQEy20dGJTSwbJ4J0/Z
	 aU0yfNkcCgI4aArKycXF1GprPZAuLf/i8RMURJZG20lJ+BfjmDY+ck5wtu3y1ZkYJs
	 Z9LwOIZNDPglOOl2Zv7qyDB/JkvQy0hlGLpFdFwfkoMRKwtmnRaytVxGp9RAmkc+UA
	 wZmMWfguTIR5VwFzjyZj2AnM1H0+Pi0Ujr6FoA+mB+8wzNNOdBljtXf0WEJ8W+XVew
	 Pm+iEepLU2HOP0a/i40UbYpFqbFV/Q/J+DqEWw66LcpaXU74yPsapFv2999d/vIbNm
	 ECKCy1Go3UWgQ==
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
	stable@vger.kernel.org
Subject: [PATCH v3 6/9] HID: hyperv: Validate VMBus packet and payload bounds on receive
Date: Sun, 13 Dec 2026 17:08:14 +0000
Message-ID: <20261213170910.3500930-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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
that input_report->header.size fits within pipe_msg->size, logging a
rate-limited error if any bounds check fails.

Fixes: b95f5bcb811e ("HID: Move the hid-hyperv driver out of staging")
Fixes: 934b7778aa7b ("HID: hyperv: validate initial device info bounds")
Closes: https://sashiko.dev/#/bug/linux-03d64dd2-820e-44e2-ba9e-b4a70f1e55ec
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Add pr_err_ratelimited() logging on all three bounds-check failure
   paths per Michael Kelley
 - Drop Hamza Mahfooz's v1 Reviewed-by following the code change

 drivers/hid/hid-hyperv.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/hid/hid-hyperv.c b/drivers/hid/hid-hyperv.c
index cfc061dbdd24..2867c600de2f 100644
--- a/drivers/hid/hid-hyperv.c
+++ b/drivers/hid/hid-hyperv.c
@@ -272,14 +272,27 @@ static void mousevsc_on_receive(struct hv_device *device,
 	struct synthhid_msg_hdr *hid_msg_hdr;
 	struct mousevsc_dev *input_dev = hv_get_drvdata(device);
 	struct synthhid_input_report *input_report;
+	u32 pkt_len = hv_pkt_datalen(packet);
 	size_t len;
 
+	if (pkt_len < sizeof(struct pipe_prt_msg) + sizeof(struct synthhid_msg_hdr)) {
+		pr_err_ratelimited("HID packet too small: %u\n", pkt_len);
+		return;
+	}
+
 	pipe_msg = (struct pipe_prt_msg *)((unsigned long)packet +
 						(packet->offset8 << 3));
 
 	if (pipe_msg->type != PIPE_MESSAGE_DATA)
 		return;
 
+	if (pipe_msg->size < sizeof(struct synthhid_msg_hdr) ||
+	    pipe_msg->size > pkt_len - sizeof(struct pipe_prt_msg)) {
+		pr_err_ratelimited("Invalid HID pipe message size: %u (pkt_len %u)\n",
+				   pipe_msg->size, pkt_len);
+		return;
+	}
+
 	hid_msg_hdr = (struct synthhid_msg_hdr *)pipe_msg->data;
 
 	switch (hid_msg_hdr->type) {
@@ -317,6 +330,14 @@ static void mousevsc_on_receive(struct hv_device *device,
 		if (!input_dev->init_complete)
 			break;
 
+		if (input_report->header.size >
+		    pipe_msg->size - sizeof(*input_report)) {
+			pr_err_ratelimited("Invalid HID input report size: %u (pipe size %u)\n",
+					   input_report->header.size,
+					   pipe_msg->size);
+			break;
+		}
+
 		len = min(input_report->header.size,
 			  (u32)sizeof(input_dev->input_buf));
 		memcpy(input_dev->input_buf, input_report->buffer, len);
-- 
2.56.1.987.g2ec0ab4260-goog

